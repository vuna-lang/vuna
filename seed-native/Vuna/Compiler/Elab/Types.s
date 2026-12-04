.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii "_"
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
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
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
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L43
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L44
  .L43:
  cmp qword ptr [rbp-144], 1
  jne .L45
  .L43x:
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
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
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L44:
  jmp .L42
  .L41:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_pendingEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_pendingEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Base_x46_Container_x46_Queue_x46_empty]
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_pendingPop
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_pendingPop:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_pop
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L58
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-120], rdx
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L59
  .L58:
  cmp qword ptr [rbp-56], 0
  jne .L60
  .L58x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L61
  .L60:
  call rt_trap_impossible
  .L61:
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_passMarkerInitial
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_passMarkerInitial:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-16], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_storeAddConstraint
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_storeAddConstraint:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L62:
  mov rax, [rbp-16]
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
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_push
  mov qword ptr [rbp-264], rax
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-176]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_csEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_csEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_pendingEmpty]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_passMarkerInitial]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutNext
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutNext:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L64:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-24]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L65:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L66:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-24]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L68:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-104]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L69:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov rdx, [rbp-264]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L70
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  jmp .L71
  .L70:
  cmp qword ptr [rbp-296], 0
  jne .L72
  .L70x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L73
  .L72:
  call rt_trap_impossible
  .L73:
  .L71:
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
  .L74:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L75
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
  .L75:
  cmp qword ptr [rbp-32], 0
  jne .L77
  .L75x:
  mov rax, 0
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L76:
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
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L80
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
  jne .L82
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
  je .L84
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L79
  .L84:
  mov rax, 0
  .L85:
  jmp .L83
  .L82:
  cmp qword ptr [rbp-72], 0
  jne .L86
  .L82x:
  mov rax, 0
  jmp .L87
  .L86:
  call rt_trap_impossible
  .L87:
  .L83:
  jmp .L81
  .L80:
  cmp qword ptr [rbp-40], 0
  jne .L88
  .L80x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L90
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L91
  .L90:
  cmp qword ptr [rbp-104], 0
  jne .L92
  .L90x:
  mov rax, 1
  jmp .L93
  .L92:
  call rt_trap_impossible
  .L93:
  .L91:
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L81:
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
  .L94:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L95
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
  je .L97
  mov rax, 1
  jmp .L98
  .L97:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L94
  .L98:
  jmp .L96
  .L95:
  cmp qword ptr [rbp-40], 0
  jne .L99
  .L95x:
  mov rax, 0
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L96:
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
  .L101:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L102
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
  je .L104
  mov rax, 1
  jmp .L105
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L101
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-40], 0
  jne .L106
  .L102x:
  mov rax, 0
  jmp .L107
  .L106:
  call rt_trap_impossible
  .L107:
  .L103:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 560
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
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStoreEmpty]
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-184], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_csEmpty]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-232], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-272], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-280], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-288], rax
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-312], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-352], rax
  mov rax, 0
  mov qword ptr [rbp-360], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-368], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-400], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-408], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-416], rax
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-440], rax
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-456], rdx
  mov rax, 0
  mov qword ptr [rbp-464], rax
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-480], rdx
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-528], rdx
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-544], rdx
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+136], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+144], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+152], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+160], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+168], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+176], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+184], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+192], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+200], rax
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
  .L108:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L109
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
  jne .L111
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L112
  .L111:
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
  .L112:
  jmp .L110
  .L109:
  cmp qword ptr [rbp-40], 0
  jne .L113
  .L109x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L114
  .L113:
  call rt_trap_impossible
  .L114:
  .L110:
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
  .L115:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L116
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
  je .L118
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L115
  .L118:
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
  .L116:
  mov rax, 0
  .L117:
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
  .L120:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L121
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
  jne .L123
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
  jmp .L120
  .L123:
  mov rax, 1
  .L124:
  jmp .L122
  .L121:
  cmp qword ptr [rbp-32], 0
  jne .L125
  .L121x:
  mov rax, 0
  jmp .L126
  .L125:
  call rt_trap_impossible
  .L126:
  .L122:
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
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-24]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutMetaSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutMetaSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L128:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-24]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  .L130:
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
  .L131:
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
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L132:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-160], rax
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-160]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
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
  .L133:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L134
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
  je .L136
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
  jmp .L137
  .L136:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L133
  .L137:
  jmp .L135
  .L134:
  cmp qword ptr [rbp-48], 0
  jne .L138
  .L134x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L135:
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
  .L140:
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
  .L141:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L142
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
  jmp .L143
  .L142:
  cmp qword ptr [rbp-48], 0
  jne .L144
  .L142x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L143:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L146:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L147
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+32]
  jmp .L148
  .L147:
  cmp qword ptr [rbp-40], 0
  jne .L149
  .L147x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  jmp .L150
  .L149:
  call rt_trap_impossible
  .L150:
  .L148:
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
  .L151:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L152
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
  jne .L154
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
  jmp .L155
  .L154:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L151
  .L155:
  jmp .L153
  .L152:
  cmp qword ptr [rbp-40], 0
  jne .L156
  .L152x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L157
  .L156:
  call rt_trap_impossible
  .L157:
  .L153:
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
  .L158:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L159
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L160
  .L159:
  test r12, r12
  jg .L161
  .L159x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L162
  .L161:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L163
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L165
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
  jne .L167
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r11, [rdi]
  call r11
  jmp .L168
  .L167:
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L168:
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
  jne .L169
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
  .L169:
  cmp qword ptr [rbp-176], 0
  jne .L171
  .L169x:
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
  jmp .L172
  .L171:
  call rt_trap_impossible
  .L172:
  .L170:
  jmp .L166
  .L165:
  cmp qword ptr [rbp-88], 1
  jne .L173
  .L165x:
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
  jne .L175
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r11, [rdi]
  call r11
  jmp .L176
  .L175:
  mov rax, [rbp-320]
  push rax
  mov rax, [rbp-312]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-304]
  call rt_apply
  add rsp, 16
  .L176:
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
  jmp .L174
  .L173:
  call rt_trap_impossible
  .L174:
  .L166:
  jmp .L164
  .L163:
  cmp rbx, 6
  jne .L177
  .L163x:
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
  jne .L179
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r11, [rdi]
  call r11
  jmp .L180
  .L179:
  mov rax, [rbp-416]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L180:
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
  jmp .L178
  .L177:
  cmp rbx, 5
  jne .L181
  .L177x:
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
  jmp .L182
  .L181:
  cmp rbx, 7
  jne .L183
  .L181x:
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
  jne .L185
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov r11, [rdi]
  call r11
  jmp .L186
  .L185:
  mov rax, [rbp-608]
  push rax
  mov rax, [rbp-600]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-592]
  call rt_apply
  add rsp, 16
  .L186:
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
  jmp .L184
  .L183:
  cmp rbx, 8
  jne .L187
  .L183x:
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
  jmp .L188
  .L187:
  cmp rbx, 12
  jne .L189
  .L187x:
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineClo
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineClo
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
  jmp .L190
  .L189:
  cmp rbx, 4
  jne .L191
  .L189x:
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
  jne .L193
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov r11, [rdi]
  call r11
  jmp .L194
  .L193:
  mov rax, [rbp-936]
  push rax
  mov rax, [rbp-928]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-920]
  call rt_apply
  add rsp, 16
  .L194:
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
  jmp .L192
  .L191:
  test rbx, rbx
  jne .L195
  .L191x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L196
  .L195:
  cmp rbx, 1
  jne .L197
  .L195x:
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
  jmp .L198
  .L197:
  cmp rbx, 2
  jne .L199
  .L197x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L200
  .L199:
  cmp rbx, 9
  jne .L201
  .L199x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L202
  .L201:
  cmp rbx, 14
  jne .L203
  .L201x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L204
  .L203:
  cmp rbx, 10
  jne .L205
  .L203x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L206
  .L205:
  cmp rbx, 11
  jne .L207
  .L205x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L208
  .L207:
  cmp rbx, 13
  jne .L209
  .L207x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L208:
  .L206:
  .L204:
  .L202:
  .L200:
  .L198:
  .L196:
  .L192:
  .L190:
  .L188:
  .L184:
  .L182:
  .L178:
  .L164:
  .L162:
  .L160:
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
  .L211:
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
  jne .L212
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r11, [rdi]
  call r11
  jmp .L213
  .L212:
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L213:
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineClo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineClo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L214:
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L215
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L216
  .L215:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L216:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  .L217:
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L218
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
  jne .L220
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
  .L220:
  cmp qword ptr [rbp-112], 0
  jne .L222
  .L220x:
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
  jmp .L223
  .L222:
  call rt_trap_impossible
  .L223:
  .L221:
  jmp .L219
  .L218:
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
  .L219:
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
  .L224:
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
  jne .L225
  mov rax, [rbp-48]
  jmp .L226
  .L225:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L227
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L228
  .L227:
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L228:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  .L226:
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
  .L229:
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
  .L230:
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
  .L231:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_rawAt
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L232:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-24]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  .L235:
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
  .L236:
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
  je .L240
  mov rax, 1
  jmp .L241
  .L240:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L237
  .L241:
  jmp .L239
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L244:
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
  .L245:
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
  .L246:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L247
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
  je .L249
  mov rax, 1
  jmp .L250
  .L249:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L246
  .L250:
  jmp .L248
  .L247:
  cmp qword ptr [rbp-40], 0
  jne .L251
  .L247x:
  mov rax, 0
  jmp .L252
  .L251:
  call rt_trap_impossible
  .L252:
  .L248:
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
  .L253:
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam255
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam255:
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
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L254:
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
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam255_1]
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
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_lam257
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_lam257:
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
  .L256:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_lam257_1]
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
  .L258:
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
  .L259:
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
  .L261:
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
  .L262:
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
  .L263:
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch_lam269
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch_lam269:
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
  .L266:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L267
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch_lam269]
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
  je .L270
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L266
  .L270:
  mov rax, 0
  .L271:
  jmp .L268
  .L267:
  cmp qword ptr [rbp-40], 0
  jne .L272
  .L267x:
  mov rax, 1
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  .L268:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsAudit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsAudit:
  push rbp
  mov rbp, rsp
  sub rsp, 304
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-104]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_bucketCount
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L275
  mov rdi, [rbp-272]
  mov rsi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch
  .L275:
  mov rax, 0
  .L276:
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
  .L277:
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
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L278:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSols
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSols:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L279:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L280:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L281:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-96]
  mov rax, [rdx+192]
  mov rdx, [rbp-96]
  mov rax, [rdx+200]
  mov rax, [rbp-152]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddLocal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddLocal:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L283:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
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
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+64]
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
  mov rdx, [rbp-112]
  mov rax, [rdx+192]
  mov rdx, [rbp-112]
  mov rax, [rdx+200]
  mov rax, [rbp-176]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxRecordBinder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxRecordBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L284:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L285
  mov rax, [rbp-40]
  jmp .L286
  .L285:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L287
  mov rax, 1
  jmp .L288x
  .L287:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_eq
  .L288:
  test rax, rax
  je .L289
  .L288x:
  mov rax, 1
  jmp .L290x
  .L289:
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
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
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_eq_int
  .L290:
  test rax, rax
  je .L291
  .L290x:
  mov rax, [rbp-40]
  jmp .L292
  .L291:
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L293
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov rax, [rbp-200]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddLocal
  .L293:
  cmp qword ptr [rbp-192], 0
  jne .L295
  .L293x:
  mov rax, [rbp-40]
  jmp .L296
  .L295:
  call rt_trap_impossible
  .L296:
  .L294:
  .L292:
  .L286:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddInst:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L297:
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
  mov rdx, [rbp-48]
  mov rax, [rdx+64]
  mov rdx, [rbp-48]
  mov rax, [rdx+72]
  mov qword ptr [rbp-128], rax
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
  mov rdx, [rbp-48]
  mov rax, [rdx+192]
  mov rdx, [rbp-48]
  mov rax, [rdx+200]
  mov rax, [rbp-128]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstKey
  test rax, rax
  je .L298
  mov rax, [rbp-16]
  jmp .L299
  .L298:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov rdx, [rbp-368]
  mov rax, [rdx+16]
  mov rdx, [rbp-368]
  mov rax, [rdx+24]
  mov rdx, [rbp-368]
  mov rax, [rdx+32]
  mov rdx, [rbp-368]
  mov rax, [rdx+40]
  mov rdx, [rbp-368]
  mov rax, [rdx+48]
  mov rdx, [rbp-368]
  mov rax, [rdx+56]
  mov rdx, [rbp-368]
  mov rax, [rdx+64]
  mov rdx, [rbp-368]
  mov rax, [rdx+72]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+80]
  mov rdx, [rbp-368]
  mov rax, [rdx+88]
  mov rdx, [rbp-368]
  mov rax, [rdx+96]
  mov rdx, [rbp-368]
  mov rax, [rdx+104]
  mov rdx, [rbp-368]
  mov rax, [rdx+112]
  mov rdx, [rbp-368]
  mov rax, [rdx+120]
  mov rdx, [rbp-368]
  mov rax, [rdx+128]
  mov rdx, [rbp-368]
  mov rax, [rdx+136]
  mov rdx, [rbp-368]
  mov rax, [rdx+144]
  mov rdx, [rbp-368]
  mov rax, [rdx+152]
  mov rdx, [rbp-368]
  mov rax, [rdx+160]
  mov rdx, [rbp-368]
  mov rax, [rdx+168]
  mov rdx, [rbp-368]
  mov rax, [rdx+176]
  mov rdx, [rbp-368]
  mov rax, [rdx+184]
  mov rdx, [rbp-368]
  mov rax, [rdx+192]
  mov rdx, [rbp-368]
  mov rax, [rdx+200]
  mov rax, [rbp-448]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStorePush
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
  mov rdx, [rbp-280]
  mov rax, [rdx+192]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+200]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-288]
  .L299:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L300:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-112]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddClass
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddClass:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L301:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov rax, [rdx+24]
  mov rdx, [rbp-128]
  mov rax, [rdx+32]
  mov rdx, [rbp-128]
  mov rax, [rdx+40]
  mov rdx, [rbp-128]
  mov rax, [rdx+48]
  mov rdx, [rbp-128]
  mov rax, [rdx+56]
  mov rdx, [rbp-128]
  mov rax, [rdx+64]
  mov rdx, [rbp-128]
  mov rax, [rdx+72]
  mov rdx, [rbp-128]
  mov rax, [rdx+80]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+88]
  mov rdx, [rbp-128]
  mov rax, [rdx+96]
  mov rdx, [rbp-128]
  mov rax, [rdx+104]
  mov rdx, [rbp-128]
  mov rax, [rdx+112]
  mov rdx, [rbp-128]
  mov rax, [rdx+120]
  mov rdx, [rbp-128]
  mov rax, [rdx+128]
  mov rdx, [rbp-128]
  mov rax, [rdx+136]
  mov rdx, [rbp-128]
  mov rax, [rdx+144]
  mov rdx, [rbp-128]
  mov rax, [rdx+152]
  mov rdx, [rbp-128]
  mov rax, [rdx+160]
  mov rdx, [rbp-128]
  mov rax, [rdx+168]
  mov rdx, [rbp-128]
  mov rax, [rdx+176]
  mov rdx, [rbp-128]
  mov rax, [rdx+184]
  mov rdx, [rbp-128]
  mov rax, [rdx+192]
  mov rdx, [rbp-128]
  mov rax, [rdx+200]
  mov rax, [rbp-216]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L302:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rax, [rbp-248]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_Queue_x46_toList
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L303:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rax, [rbp-248]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_size
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNextConstraintId
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNextConstraintId:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L304:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rax, [rbp-256]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPopPending
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPopPending:
  push rbp
  mov rbp, rsp
  sub rsp, 912
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L305:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rax, [rbp-248]
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_pendingPop
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L306
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-352], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-352]
  mov rax, [rdx]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+24]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+32]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+40]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+48]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+56]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+64]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+72]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+80]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov rdx, [rbp-456]
  mov rax, [rdx+16]
  mov rdx, [rbp-456]
  mov rax, [rdx+24]
  mov rdx, [rbp-456]
  mov rax, [rdx+32]
  mov rdx, [rbp-456]
  mov rax, [rdx+40]
  mov rdx, [rbp-456]
  mov rax, [rdx+48]
  mov rdx, [rbp-456]
  mov rax, [rdx+56]
  mov rdx, [rbp-456]
  mov rax, [rdx+64]
  mov rdx, [rbp-456]
  mov rax, [rdx+72]
  mov rdx, [rbp-456]
  mov rax, [rdx+80]
  mov rdx, [rbp-456]
  mov rax, [rdx+88]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-456]
  mov rax, [rdx+96]
  mov rdx, [rbp-456]
  mov rax, [rdx+104]
  mov rdx, [rbp-456]
  mov rax, [rdx+112]
  mov rdx, [rbp-456]
  mov rax, [rdx+120]
  mov rdx, [rbp-456]
  mov rax, [rdx+128]
  mov rdx, [rbp-456]
  mov rax, [rdx+136]
  mov rdx, [rbp-456]
  mov rax, [rdx+144]
  mov rdx, [rbp-456]
  mov rax, [rdx+152]
  mov rdx, [rbp-456]
  mov rax, [rdx+160]
  mov rdx, [rbp-456]
  mov rax, [rdx+168]
  mov rdx, [rbp-456]
  mov rax, [rdx+176]
  mov rdx, [rbp-456]
  mov rax, [rdx+184]
  mov rdx, [rbp-456]
  mov rax, [rdx+192]
  mov rdx, [rbp-456]
  mov rax, [rdx+200]
  mov rax, [rbp-552]
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-672]
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-672]
  mov rax, [rdx+24]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rdx, [rbp-360]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+96]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+104]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+112]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+120]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+128]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+136]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+144]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+152]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+160]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+168]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+176]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+184]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+192]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-352]
  mov rax, [rdx+200]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-360]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-880]
  mov qword ptr [rdx], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L307
  .L306:
  cmp qword ptr [rbp-304], 0
  jne .L308
  .L306x:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L307:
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
  .L310:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov qword ptr [rbp-128], rax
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rax, [rbp-128]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-256]
  mov rax, [rdx]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+24]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+32]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+40]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+48]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+56]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+64]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+72]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+80]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-360]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-360]
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov rdx, [rbp-408]
  mov rax, [rdx+16]
  mov rdx, [rbp-408]
  mov rax, [rdx+24]
  mov rax, [rbp-416]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_push
  mov qword ptr [rbp-464], rax
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-480], rdx
  mov rax, [rbp-376]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-504], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rdx, [rbp-264]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+96]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+104]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+112]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+120]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+128]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+136]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+144]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+152]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+160]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+168]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+176]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+184]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+192]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-256]
  mov rax, [rdx+200]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-264]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPending
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPending:
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L311:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov rax, [rdx+32]
  mov rdx, [rbp-136]
  mov rax, [rdx+40]
  mov rdx, [rbp-136]
  mov rax, [rdx+48]
  mov rdx, [rbp-136]
  mov rax, [rdx+56]
  mov rdx, [rbp-136]
  mov rax, [rdx+64]
  mov rdx, [rbp-136]
  mov rax, [rdx+72]
  mov rdx, [rbp-136]
  mov rax, [rdx+80]
  mov rdx, [rbp-136]
  mov rax, [rdx+88]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+96]
  mov rdx, [rbp-136]
  mov rax, [rdx+104]
  mov rdx, [rbp-136]
  mov rax, [rdx+112]
  mov rdx, [rbp-136]
  mov rax, [rdx+120]
  mov rdx, [rbp-136]
  mov rax, [rdx+128]
  mov rdx, [rbp-136]
  mov rax, [rdx+136]
  mov rdx, [rbp-136]
  mov rax, [rdx+144]
  mov rdx, [rbp-136]
  mov rax, [rdx+152]
  mov rdx, [rbp-136]
  mov rax, [rdx+160]
  mov rdx, [rbp-136]
  mov rax, [rdx+168]
  mov rdx, [rbp-136]
  mov rax, [rdx+176]
  mov rdx, [rbp-136]
  mov rax, [rdx+184]
  mov rdx, [rbp-136]
  mov rax, [rdx+192]
  mov rdx, [rbp-136]
  mov rax, [rdx+200]
  mov rax, [rbp-232]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-408], rdx
  mov rdi, 0
  mov rsi, [rbp-24]
  call vuna_Base_x46_Container_x46_Queue_x46_lenIntGo
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-448], rdx
  mov rax, [rbp-368]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-472], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddConstraint
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddConstraint:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L312:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+72]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+80]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov rdx, [rbp-168]
  mov rax, [rdx+40]
  mov rdx, [rbp-168]
  mov rax, [rdx+48]
  mov rdx, [rbp-168]
  mov rax, [rdx+56]
  mov rdx, [rbp-168]
  mov rax, [rdx+64]
  mov rdx, [rbp-168]
  mov rax, [rdx+72]
  mov rdx, [rbp-168]
  mov rax, [rdx+80]
  mov rdx, [rbp-168]
  mov rax, [rdx+88]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+96]
  mov rdx, [rbp-168]
  mov rax, [rdx+104]
  mov rdx, [rbp-168]
  mov rax, [rdx+112]
  mov rdx, [rbp-168]
  mov rax, [rdx+120]
  mov rdx, [rbp-168]
  mov rax, [rdx+128]
  mov rdx, [rbp-168]
  mov rax, [rdx+136]
  mov rdx, [rbp-168]
  mov rax, [rdx+144]
  mov rdx, [rbp-168]
  mov rax, [rdx+152]
  mov rdx, [rbp-168]
  mov rax, [rdx+160]
  mov rdx, [rbp-168]
  mov rax, [rdx+168]
  mov rdx, [rbp-168]
  mov rax, [rdx+176]
  mov rdx, [rbp-168]
  mov rax, [rdx+184]
  mov rdx, [rbp-168]
  mov rax, [rdx+192]
  mov rdx, [rbp-168]
  mov rax, [rdx+200]
  mov rax, [rbp-264]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov rdx, [rbp-400]
  mov rcx, [rbp-408]
  mov r8, [rbp-416]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_storeAddConstraint
  mov rdx, [rbp-72]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+96]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+104]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+112]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+120]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+128]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+136]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+144]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+152]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+160]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+168]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+176]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+184]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+192]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-64]
  mov rax, [rdx+200]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecTriedAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecTriedAt:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L313:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov qword ptr [rbp-128], rax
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rax, [rbp-128]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rax, [rbp-272]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-24]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRecordTried
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRecordTried:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L314:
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
  mov rdx, [rbp-40]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov rax, [rdx+88]
  mov qword ptr [rbp-136], rax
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
  mov rdx, [rbp-40]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov rax, [rdx+200]
  mov rax, [rbp-136]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-264]
  mov rax, [rdx+56]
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
  mov rax, [rbp-256]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+16]
  mov rdx, [rbp-368]
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov rdx, [rbp-424]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-424]
  mov rax, [rdx+24]
  mov rax, [rbp-448]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-480], rax
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-496], rdx
  mov rax, [rbp-400]
  mov qword ptr [rbp-504], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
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
  mov rdx, [rbp-264]
  mov rax, [rdx+192]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+200]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-272]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L315:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-128]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddDef
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddDef:
  push rbp
  mov rbp, rsp
  sub rsp, 1280
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L316:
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
  mov rdx, [rbp-64]
  mov rax, [rdx+192]
  mov rdx, [rbp-64]
  mov rax, [rdx+200]
  mov rax, [rbp-96]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_memDataNameIn
  test rax, rax
  je .L317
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
  mov rdx, [rbp-288]
  mov rax, [rdx+192]
  mov rdx, [rbp-288]
  mov rax, [rdx+200]
  mov rax, [rbp-392]
  jmp .L318
  .L317:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-504], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov rax, [rbp-528]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  mov rdx, [rbp-584]
  mov rax, [rdx+16]
  mov rdx, [rbp-584]
  mov rax, [rdx+24]
  mov rdx, [rbp-584]
  mov rax, [rdx+32]
  mov rdx, [rbp-584]
  mov rax, [rdx+40]
  mov rdx, [rbp-584]
  mov rax, [rdx+48]
  mov rdx, [rbp-584]
  mov rax, [rdx+56]
  mov rdx, [rbp-584]
  mov rax, [rdx+64]
  mov rdx, [rbp-584]
  mov rax, [rdx+72]
  mov rdx, [rbp-584]
  mov rax, [rdx+80]
  mov rdx, [rbp-584]
  mov rax, [rdx+88]
  mov rdx, [rbp-584]
  mov rax, [rdx+96]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-584]
  mov rax, [rdx+104]
  mov rdx, [rbp-584]
  mov rax, [rdx+112]
  mov rdx, [rbp-584]
  mov rax, [rdx+120]
  mov rdx, [rbp-584]
  mov rax, [rdx+128]
  mov rdx, [rbp-584]
  mov rax, [rdx+136]
  mov rdx, [rbp-584]
  mov rax, [rdx+144]
  mov rdx, [rbp-584]
  mov rax, [rdx+152]
  mov rdx, [rbp-584]
  mov rax, [rdx+160]
  mov rdx, [rbp-584]
  mov rax, [rdx+168]
  mov rdx, [rbp-584]
  mov rax, [rdx+176]
  mov rdx, [rbp-584]
  mov rax, [rdx+184]
  mov rdx, [rbp-584]
  mov rax, [rdx+192]
  mov rdx, [rbp-584]
  mov rax, [rdx+200]
  mov rax, [rbp-688]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov rdx, [rbp-544]
  mov rcx, [rbp-576]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L318:
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-816], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-816]
  mov rax, [rdx]
  mov rdx, [rbp-824]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+8]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-856]
  mov rax, [rdx+8]
  mov rdx, [rbp-856]
  mov rax, [rdx+16]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-856]
  mov rax, [rdx+24]
  mov rdx, [rbp-856]
  mov rax, [rdx+32]
  mov rdx, [rbp-856]
  mov rax, [rdx+40]
  mov rdx, [rbp-856]
  mov rax, [rdx+48]
  mov rdx, [rbp-856]
  mov rax, [rdx+56]
  mov rdx, [rbp-856]
  mov rax, [rdx+64]
  mov rdx, [rbp-856]
  mov rax, [rdx+72]
  mov rdx, [rbp-856]
  mov rax, [rdx+80]
  mov rdx, [rbp-856]
  mov rax, [rdx+88]
  mov rdx, [rbp-856]
  mov rax, [rdx+96]
  mov rdx, [rbp-856]
  mov rax, [rdx+104]
  mov rdx, [rbp-856]
  mov rax, [rdx+112]
  mov rdx, [rbp-856]
  mov rax, [rdx+120]
  mov rdx, [rbp-856]
  mov rax, [rdx+128]
  mov rdx, [rbp-856]
  mov rax, [rdx+136]
  mov rdx, [rbp-856]
  mov rax, [rdx+144]
  mov rdx, [rbp-856]
  mov rax, [rdx+152]
  mov rdx, [rbp-856]
  mov rax, [rdx+160]
  mov rdx, [rbp-856]
  mov rax, [rdx+168]
  mov rdx, [rbp-856]
  mov rax, [rdx+176]
  mov rdx, [rbp-856]
  mov rax, [rdx+184]
  mov rdx, [rbp-856]
  mov rax, [rdx+192]
  mov rdx, [rbp-856]
  mov rax, [rdx+200]
  mov rax, [rbp-880]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+24]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+32]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+40]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+48]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+56]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+64]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+72]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+80]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+88]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-808]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+104]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+112]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+120]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+128]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+136]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+144]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+152]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+160]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+168]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+176]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+184]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+192]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-816]
  mov rax, [rdx+200]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-824]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRemoveDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRemoveDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L319:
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
  mov rdx, [rbp-56]
  mov rax, [rdx+88]
  mov rdx, [rbp-56]
  mov rax, [rdx+96]
  mov qword ptr [rbp-160], rax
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
  mov rdx, [rbp-56]
  mov rax, [rdx+192]
  mov rdx, [rbp-56]
  mov rax, [rdx+200]
  mov rax, [rbp-160]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_remove
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-288]
  mov rax, [rdx+72]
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
  mov rax, [rbp-280]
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
  mov rdx, [rbp-288]
  mov rax, [rdx+192]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+200]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-296]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L320:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-136]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L321:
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
  mov qword ptr [rbp-144], rax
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-144]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols:
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L322:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rax, [rbp-48]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L323
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rax, [rbp-264]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov rdi, [rbp-288]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_prefixUntilId
  jmp .L324
  .L323:
  cmp qword ptr [rbp-256], 0
  jne .L325
  .L323x:
  mov rax, [rbp-24]
  jmp .L326
  .L325:
  call rt_trap_impossible
  .L326:
  .L324:
  mov qword ptr [rbp-304], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-312], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-328], rax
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
  mov qword ptr [rbp-456], rax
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
  mov rdx, [rbp-336]
  mov rax, [rdx+192]
  mov rdx, [rbp-336]
  mov rax, [rdx+200]
  mov rax, [rbp-456]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov rdx, [rbp-328]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-568], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-568]
  mov rax, [rdx]
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+16]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+24]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+32]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+40]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+48]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+56]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+64]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+72]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+80]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+88]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+96]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+104]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+120]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+128]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+136]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+144]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+152]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+160]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+168]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+176]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+184]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+192]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-568]
  mov rax, [rdx+200]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-576]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf:
  push rbp
  mov rbp, rsp
  sub rsp, 288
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
  mov qword ptr [rbp-144], rax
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-144]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L328
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L329
  .L328:
  cmp qword ptr [rbp-248], 0
  jne .L330
  .L328x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L331
  .L330:
  call rt_trap_impossible
  .L331:
  .L329:
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPassMarker
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPassMarker:
  push rbp
  mov rbp, rsp
  sub rsp, 912
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L332:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rax, [rbp-264]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov rdx, [rbp-312]
  mov rax, [rdx+16]
  mov rdx, [rbp-312]
  mov rax, [rdx+24]
  mov rdx, [rbp-312]
  mov rax, [rdx+32]
  mov rdx, [rbp-312]
  mov rax, [rdx+40]
  mov rdx, [rbp-312]
  mov rax, [rdx+48]
  mov rdx, [rbp-312]
  mov rax, [rdx+56]
  mov rdx, [rbp-312]
  mov rax, [rdx+64]
  mov rdx, [rbp-312]
  mov rax, [rdx+72]
  mov rdx, [rbp-312]
  mov rax, [rdx+80]
  mov rdx, [rbp-312]
  mov rax, [rdx+88]
  mov rdx, [rbp-312]
  mov rax, [rdx+96]
  mov rdx, [rbp-312]
  mov rax, [rdx+104]
  mov rdx, [rbp-312]
  mov rax, [rdx+112]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+120]
  mov rdx, [rbp-312]
  mov rax, [rdx+128]
  mov rdx, [rbp-312]
  mov rax, [rdx+136]
  mov rdx, [rbp-312]
  mov rax, [rdx+144]
  mov rdx, [rbp-312]
  mov rax, [rdx+152]
  mov rdx, [rbp-312]
  mov rax, [rdx+160]
  mov rdx, [rbp-312]
  mov rax, [rdx+168]
  mov rdx, [rbp-312]
  mov rax, [rdx+176]
  mov rdx, [rbp-312]
  mov rax, [rdx+184]
  mov rdx, [rbp-312]
  mov rax, [rdx+192]
  mov rdx, [rbp-312]
  mov rax, [rdx+200]
  mov rax, [rbp-432]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 1
  jne .L333
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov rdx, [rbp-528]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L334
  .L333:
  cmp qword ptr [rbp-536], 0
  jne .L335
  .L333x:
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov rdx, [rbp-528]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L336
  .L335:
  call rt_trap_impossible
  .L336:
  .L334:
  mov qword ptr [rbp-576], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-600], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-608], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-608]
  mov rax, [rdx]
  mov rdx, [rbp-616]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+16]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+24]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+32]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+40]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+48]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+56]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+64]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+72]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+80]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-240]
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-712]
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-712]
  mov rax, [rdx+24]
  mov rax, [rbp-720]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-776], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rdx, [rbp-616]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+96]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+104]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+112]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+120]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+128]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+136]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+144]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+152]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+160]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+168]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+176]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+184]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+192]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-608]
  mov rax, [rdx+200]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-616]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDictPassIdle
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDictPassIdle:
  push rbp
  mov rbp, rsp
  sub rsp, 672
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov rdx, [rbp-320]
  mov rax, [rdx+24]
  mov rax, [rbp-336]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L338
  mov rax, [rbp-304]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov rdx, [rbp-392]
  mov rax, [rdx+16]
  mov rdx, [rbp-392]
  mov rax, [rdx+24]
  mov rdx, [rbp-392]
  mov rax, [rdx+32]
  mov rdx, [rbp-392]
  mov rax, [rdx+40]
  mov rdx, [rbp-392]
  mov rax, [rdx+48]
  mov rdx, [rbp-392]
  mov rax, [rdx+56]
  mov rdx, [rbp-392]
  mov rax, [rdx+64]
  mov rdx, [rbp-392]
  mov rax, [rdx+72]
  mov rdx, [rbp-392]
  mov rax, [rdx+80]
  mov rdx, [rbp-392]
  mov rax, [rdx+88]
  mov rdx, [rbp-392]
  mov rax, [rdx+96]
  mov rdx, [rbp-392]
  mov rax, [rdx+104]
  mov rdx, [rbp-392]
  mov rax, [rdx+112]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-392]
  mov rax, [rdx+120]
  mov rdx, [rbp-392]
  mov rax, [rdx+128]
  mov rdx, [rbp-392]
  mov rax, [rdx+136]
  mov rdx, [rbp-392]
  mov rax, [rdx+144]
  mov rdx, [rbp-392]
  mov rax, [rdx+152]
  mov rdx, [rbp-392]
  mov rax, [rdx+160]
  mov rdx, [rbp-392]
  mov rax, [rdx+168]
  mov rdx, [rbp-392]
  mov rax, [rdx+176]
  mov rdx, [rbp-392]
  mov rax, [rdx+184]
  mov rdx, [rbp-392]
  mov rax, [rdx+192]
  mov rdx, [rbp-392]
  mov rax, [rdx+200]
  mov rax, [rbp-512]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 1
  jne .L340
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov rdx, [rbp-608]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L341
  .L340:
  cmp qword ptr [rbp-616], 0
  jne .L342
  .L340x:
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov rdx, [rbp-608]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L343
  .L342:
  call rt_trap_impossible
  .L343:
  .L341:
  mov qword ptr [rbp-656], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L338:
  mov rax, 0
  .L339:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDepthTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDepthTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L344:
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
  mov qword ptr [rbp-152], rax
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-152]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP:
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L345:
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
  mov qword ptr [rbp-144], rax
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-144]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov rax, [rdx+40]
  mov rdx, [rbp-248]
  mov rax, [rdx+48]
  mov rdx, [rbp-248]
  mov rax, [rdx+56]
  mov rdx, [rbp-248]
  mov rax, [rdx+64]
  mov rdx, [rbp-248]
  mov rax, [rdx+72]
  mov rdx, [rbp-248]
  mov rax, [rdx+80]
  mov rdx, [rbp-248]
  mov rax, [rdx+88]
  mov rdx, [rbp-248]
  mov rax, [rdx+96]
  mov rdx, [rbp-248]
  mov rax, [rdx+104]
  mov rdx, [rbp-248]
  mov rax, [rdx+112]
  mov rdx, [rbp-248]
  mov rax, [rdx+120]
  mov rdx, [rbp-248]
  mov rax, [rdx+128]
  mov rdx, [rbp-248]
  mov rax, [rdx+136]
  mov rdx, [rbp-248]
  mov rax, [rdx+144]
  mov rdx, [rbp-248]
  mov rax, [rdx+152]
  mov rdx, [rbp-248]
  mov rax, [rdx+160]
  mov rdx, [rbp-248]
  mov rax, [rdx+168]
  mov rdx, [rbp-248]
  mov rax, [rdx+176]
  mov rdx, [rbp-248]
  mov rax, [rdx+184]
  mov rdx, [rbp-248]
  mov rax, [rdx+192]
  mov rdx, [rbp-248]
  mov rax, [rdx+200]
  mov rax, [rbp-264]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov rdx, [rbp-472]
  mov rax, [rdx+16]
  mov rdx, [rbp-472]
  mov rax, [rdx+24]
  mov rdx, [rbp-472]
  mov rax, [rdx+32]
  mov rdx, [rbp-472]
  mov rax, [rdx+40]
  mov rdx, [rbp-472]
  mov rax, [rdx+48]
  mov rdx, [rbp-472]
  mov rax, [rdx+56]
  mov rdx, [rbp-472]
  mov rax, [rdx+64]
  mov rdx, [rbp-472]
  mov rax, [rdx+72]
  mov rdx, [rbp-472]
  mov rax, [rdx+80]
  mov rdx, [rbp-472]
  mov rax, [rdx+88]
  mov rdx, [rbp-472]
  mov rax, [rdx+96]
  mov rdx, [rbp-472]
  mov rax, [rdx+104]
  mov rdx, [rbp-472]
  mov rax, [rdx+112]
  mov rdx, [rbp-472]
  mov rax, [rdx+120]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-472]
  mov rax, [rdx+128]
  mov rdx, [rbp-472]
  mov rax, [rdx+136]
  mov rdx, [rbp-472]
  mov rax, [rdx+144]
  mov rdx, [rbp-472]
  mov rax, [rdx+152]
  mov rdx, [rbp-472]
  mov rax, [rdx+160]
  mov rdx, [rbp-472]
  mov rax, [rdx+168]
  mov rdx, [rbp-472]
  mov rax, [rdx+176]
  mov rdx, [rbp-472]
  mov rax, [rdx+184]
  mov rdx, [rbp-472]
  mov rax, [rdx+192]
  mov rdx, [rbp-472]
  mov rax, [rdx+200]
  mov rax, [rbp-600]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_newMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_newMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 1056
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L346:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rax, [rbp-40]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-272], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rdx, [rbp-304]
  mov rax, [rdx+16]
  mov rdx, [rbp-304]
  mov rax, [rdx+24]
  mov rdx, [rbp-304]
  mov rax, [rdx+32]
  mov rdx, [rbp-304]
  mov rax, [rdx+40]
  mov rdx, [rbp-304]
  mov rax, [rdx+48]
  mov rdx, [rbp-304]
  mov rax, [rdx+56]
  mov rdx, [rbp-304]
  mov rax, [rdx+64]
  mov rdx, [rbp-304]
  mov rax, [rdx+72]
  mov rdx, [rbp-304]
  mov rax, [rdx+80]
  mov rdx, [rbp-304]
  mov rax, [rdx+88]
  mov rdx, [rbp-304]
  mov rax, [rdx+96]
  mov rdx, [rbp-304]
  mov rax, [rdx+104]
  mov rdx, [rbp-304]
  mov rax, [rdx+112]
  mov rdx, [rbp-304]
  mov rax, [rdx+120]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+128]
  mov rdx, [rbp-304]
  mov rax, [rdx+136]
  mov rdx, [rbp-304]
  mov rax, [rdx+144]
  mov rdx, [rbp-304]
  mov rax, [rdx+152]
  mov rdx, [rbp-304]
  mov rax, [rdx+160]
  mov rdx, [rbp-304]
  mov rax, [rdx+168]
  mov rdx, [rbp-304]
  mov rax, [rdx+176]
  mov rdx, [rbp-304]
  mov rax, [rdx+184]
  mov rdx, [rbp-304]
  mov rax, [rdx+192]
  mov rdx, [rbp-304]
  mov rax, [rdx+200]
  mov rax, [rbp-432]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, [rbp-288]
  mov rcx, [rbp-296]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-560], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-248]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+8]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+16]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+24]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+32]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-648]
  mov rax, [rdx+8]
  mov rdx, [rbp-648]
  mov rax, [rdx+16]
  mov rdx, [rbp-648]
  mov rax, [rdx+24]
  mov rdx, [rbp-648]
  mov rax, [rdx+32]
  mov rdx, [rbp-648]
  mov rax, [rdx+40]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-648]
  mov rax, [rdx+48]
  mov rdx, [rbp-648]
  mov rax, [rdx+56]
  mov rdx, [rbp-648]
  mov rax, [rdx+64]
  mov rdx, [rbp-648]
  mov rax, [rdx+72]
  mov rdx, [rbp-648]
  mov rax, [rdx+80]
  mov rdx, [rbp-648]
  mov rax, [rdx+88]
  mov rdx, [rbp-648]
  mov rax, [rdx+96]
  mov rdx, [rbp-648]
  mov rax, [rdx+104]
  mov rdx, [rbp-648]
  mov rax, [rdx+112]
  mov rdx, [rbp-648]
  mov rax, [rdx+120]
  mov rdx, [rbp-648]
  mov rax, [rdx+128]
  mov rdx, [rbp-648]
  mov rax, [rdx+136]
  mov rdx, [rbp-648]
  mov rax, [rdx+144]
  mov rdx, [rbp-648]
  mov rax, [rdx+152]
  mov rdx, [rbp-648]
  mov rax, [rdx+160]
  mov rdx, [rbp-648]
  mov rax, [rdx+168]
  mov rdx, [rbp-648]
  mov rax, [rdx+176]
  mov rdx, [rbp-648]
  mov rax, [rdx+184]
  mov rdx, [rbp-648]
  mov rax, [rdx+192]
  mov rdx, [rbp-648]
  mov rax, [rdx+200]
  mov rax, [rbp-696]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-568]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+48]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+56]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+64]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+72]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+80]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+88]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+96]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+104]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+112]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-528]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+128]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+136]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+144]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+152]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+160]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+168]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+176]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+184]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+192]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-560]
  mov rax, [rdx+200]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-568]
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal:
  push rbp
  mov rbp, rsp
  sub rsp, 960
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L347:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov qword ptr [rbp-136], rax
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rax, [rbp-136]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov rdx, [rbp-256]
  mov rax, [rdx+24]
  mov rdx, [rbp-256]
  mov rax, [rdx+32]
  mov rdx, [rbp-256]
  mov rax, [rdx+40]
  mov rdx, [rbp-256]
  mov rax, [rdx+48]
  mov rdx, [rbp-256]
  mov rax, [rdx+56]
  mov rdx, [rbp-256]
  mov rax, [rdx+64]
  mov rdx, [rbp-256]
  mov rax, [rdx+72]
  mov rdx, [rbp-256]
  mov rax, [rdx+80]
  mov rdx, [rbp-256]
  mov rax, [rdx+88]
  mov rdx, [rbp-256]
  mov rax, [rdx+96]
  mov rdx, [rbp-256]
  mov rax, [rdx+104]
  mov rdx, [rbp-256]
  mov rax, [rdx+112]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+120]
  mov rdx, [rbp-256]
  mov rax, [rdx+128]
  mov rdx, [rbp-256]
  mov rax, [rdx+136]
  mov rdx, [rbp-256]
  mov rax, [rdx+144]
  mov rdx, [rbp-256]
  mov rax, [rdx+152]
  mov rdx, [rbp-256]
  mov rax, [rdx+160]
  mov rdx, [rbp-256]
  mov rax, [rdx+168]
  mov rdx, [rbp-256]
  mov rax, [rdx+176]
  mov rdx, [rbp-256]
  mov rax, [rdx+184]
  mov rdx, [rbp-256]
  mov rax, [rdx+192]
  mov rdx, [rbp-256]
  mov rax, [rdx+200]
  mov rax, [rbp-376]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-480]
  mov rax, [rdx+16]
  mov rdx, [rbp-480]
  mov rax, [rdx+24]
  mov rdx, [rbp-480]
  mov rax, [rdx+32]
  mov rdx, [rbp-480]
  mov rax, [rdx+40]
  mov rdx, [rbp-480]
  mov rax, [rdx+48]
  mov rdx, [rbp-480]
  mov rax, [rdx+56]
  mov rdx, [rbp-480]
  mov rax, [rdx+64]
  mov rdx, [rbp-480]
  mov rax, [rdx+72]
  mov rdx, [rbp-480]
  mov rax, [rdx+80]
  mov rdx, [rbp-480]
  mov rax, [rdx+88]
  mov rdx, [rbp-480]
  mov rax, [rdx+96]
  mov rdx, [rbp-480]
  mov rax, [rdx+104]
  mov rdx, [rbp-480]
  mov rax, [rdx+112]
  mov rdx, [rbp-480]
  mov rax, [rdx+120]
  mov rdx, [rbp-480]
  mov rax, [rdx+128]
  mov rdx, [rbp-480]
  mov rax, [rdx+136]
  mov rdx, [rbp-480]
  mov rax, [rdx+144]
  mov rdx, [rbp-480]
  mov rax, [rdx+152]
  mov rdx, [rbp-480]
  mov rax, [rdx+160]
  mov rdx, [rbp-480]
  mov rax, [rdx+168]
  mov rdx, [rbp-480]
  mov rax, [rdx+176]
  mov rdx, [rbp-480]
  mov rax, [rdx+184]
  mov rdx, [rbp-480]
  mov rax, [rdx+192]
  mov rdx, [rbp-480]
  mov rax, [rdx+200]
  mov rax, [rbp-496]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-704]
  mov rax, [rdx+8]
  mov rdx, [rbp-704]
  mov rax, [rdx+16]
  mov rdx, [rbp-704]
  mov rax, [rdx+24]
  mov rdx, [rbp-704]
  mov rax, [rdx+32]
  mov rdx, [rbp-704]
  mov rax, [rdx+40]
  mov rdx, [rbp-704]
  mov rax, [rdx+48]
  mov rdx, [rbp-704]
  mov rax, [rdx+56]
  mov rdx, [rbp-704]
  mov rax, [rdx+64]
  mov rdx, [rbp-704]
  mov rax, [rdx+72]
  mov rdx, [rbp-704]
  mov rax, [rdx+80]
  mov rdx, [rbp-704]
  mov rax, [rdx+88]
  mov rdx, [rbp-704]
  mov rax, [rdx+96]
  mov rdx, [rbp-704]
  mov rax, [rdx+104]
  mov rdx, [rbp-704]
  mov rax, [rdx+112]
  mov rdx, [rbp-704]
  mov rax, [rdx+120]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-704]
  mov rax, [rdx+128]
  mov rdx, [rbp-704]
  mov rax, [rdx+136]
  mov rdx, [rbp-704]
  mov rax, [rdx+144]
  mov rdx, [rbp-704]
  mov rax, [rdx+152]
  mov rdx, [rbp-704]
  mov rax, [rdx+160]
  mov rdx, [rbp-704]
  mov rax, [rdx+168]
  mov rdx, [rbp-704]
  mov rax, [rdx+176]
  mov rdx, [rbp-704]
  mov rax, [rdx+184]
  mov rdx, [rbp-704]
  mov rax, [rdx+192]
  mov rdx, [rbp-704]
  mov rax, [rdx+200]
  mov rax, [rbp-832]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-928]
  mov qword ptr [rdx], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-936]
  mov rdx, [rbp-944]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCtorFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCtorFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L348:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-184]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecHasLinear
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecHasLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L349:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-192]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddData
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddData:
  push rbp
  mov rbp, rsp
  sub rsp, 1728
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L350:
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
  mov rdx, [rbp-56]
  mov rax, [rdx+136]
  mov rdx, [rbp-56]
  mov rax, [rdx+144]
  mov qword ptr [rbp-208], rax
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
  mov rdx, [rbp-56]
  mov rax, [rdx+192]
  mov rdx, [rbp-56]
  mov rax, [rdx+200]
  mov rax, [rbp-208]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-280], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-288], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rdx, [rbp-304]
  mov rax, [rdx+16]
  mov rdx, [rbp-304]
  mov rax, [rdx+24]
  mov rdx, [rbp-304]
  mov rax, [rdx+32]
  mov rdx, [rbp-304]
  mov rax, [rdx+40]
  mov rdx, [rbp-304]
  mov rax, [rdx+48]
  mov rdx, [rbp-304]
  mov rax, [rdx+56]
  mov rdx, [rbp-304]
  mov rax, [rdx+64]
  mov rax, [rbp-312]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov rdx, [rbp-448]
  mov rax, [rdx+16]
  mov rdx, [rbp-448]
  mov rax, [rdx+24]
  mov rdx, [rbp-448]
  mov rax, [rdx+32]
  mov qword ptr [rbp-488], rax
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
  mov rdx, [rbp-448]
  mov rax, [rdx+192]
  mov rdx, [rbp-448]
  mov rax, [rdx+200]
  mov rax, [rbp-488]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, [rbp-440]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-680], rax
  mov rdi, 208
  call rt_alloc_fast
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-680]
  mov rax, [rdx]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+8]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+16]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-720]
  mov rax, [rdx+8]
  mov rdx, [rbp-720]
  mov rax, [rdx+16]
  mov rdx, [rbp-720]
  mov rax, [rdx+24]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-720]
  mov rax, [rdx+32]
  mov rdx, [rbp-720]
  mov rax, [rdx+40]
  mov rdx, [rbp-720]
  mov rax, [rdx+48]
  mov rdx, [rbp-720]
  mov rax, [rdx+56]
  mov rdx, [rbp-720]
  mov rax, [rdx+64]
  mov rdx, [rbp-720]
  mov rax, [rdx+72]
  mov rdx, [rbp-720]
  mov rax, [rdx+80]
  mov rdx, [rbp-720]
  mov rax, [rdx+88]
  mov rdx, [rbp-720]
  mov rax, [rdx+96]
  mov rdx, [rbp-720]
  mov rax, [rdx+104]
  mov rdx, [rbp-720]
  mov rax, [rdx+112]
  mov rdx, [rbp-720]
  mov rax, [rdx+120]
  mov rdx, [rbp-720]
  mov rax, [rdx+128]
  mov rdx, [rbp-720]
  mov rax, [rdx+136]
  mov rdx, [rbp-720]
  mov rax, [rdx+144]
  mov rdx, [rbp-720]
  mov rax, [rdx+152]
  mov rdx, [rbp-720]
  mov rax, [rdx+160]
  mov rdx, [rbp-720]
  mov rax, [rdx+168]
  mov rdx, [rbp-720]
  mov rax, [rdx+176]
  mov rdx, [rbp-720]
  mov rax, [rdx+184]
  mov rdx, [rbp-720]
  mov rax, [rdx+192]
  mov rdx, [rbp-720]
  mov rax, [rdx+200]
  mov rax, [rbp-752]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-960], rdx
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-936]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-688]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+40]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+48]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+56]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+64]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+72]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+80]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+88]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+96]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+104]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+112]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+120]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+128]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+136]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-280]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1112]
  mov rax, [rdx+8]
  mov rdx, [rbp-1112]
  mov rax, [rdx+16]
  mov rdx, [rbp-1112]
  mov rax, [rdx+24]
  mov rdx, [rbp-1112]
  mov rax, [rdx+32]
  mov rdx, [rbp-1112]
  mov rax, [rdx+40]
  mov rdx, [rbp-1112]
  mov rax, [rdx+48]
  mov rdx, [rbp-1112]
  mov rax, [rdx+56]
  mov rdx, [rbp-1112]
  mov rax, [rdx+64]
  mov rdx, [rbp-1112]
  mov rax, [rdx+72]
  mov rdx, [rbp-1112]
  mov rax, [rdx+80]
  mov rdx, [rbp-1112]
  mov rax, [rdx+88]
  mov rdx, [rbp-1112]
  mov rax, [rdx+96]
  mov rdx, [rbp-1112]
  mov rax, [rdx+104]
  mov rdx, [rbp-1112]
  mov rax, [rdx+112]
  mov rdx, [rbp-1112]
  mov rax, [rdx+120]
  mov rdx, [rbp-1112]
  mov rax, [rdx+128]
  mov rdx, [rbp-1112]
  mov rax, [rdx+136]
  mov rdx, [rbp-1112]
  mov rax, [rdx+144]
  mov rdx, [rbp-1112]
  mov rax, [rdx+152]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-1112]
  mov rax, [rdx+160]
  mov rdx, [rbp-1112]
  mov rax, [rdx+168]
  mov rdx, [rbp-1112]
  mov rax, [rdx+176]
  mov rdx, [rbp-1112]
  mov rax, [rdx+184]
  mov rdx, [rbp-1112]
  mov rax, [rdx+192]
  mov rdx, [rbp-1112]
  mov rax, [rdx+200]
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf
  mov qword ptr [rbp-1336], rax
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1352], rdx
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1336]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1328]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-688]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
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
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-1384]
  mov rax, [rdx+48]
  mov rdx, [rbp-1384]
  mov rax, [rdx+56]
  mov rdx, [rbp-1384]
  mov rax, [rdx+64]
  mov rax, [rbp-1432]
  test rax, rax
  je .L351
  mov rax, 1
  jmp .L352
  .L351:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1464]
  mov rax, [rdx+8]
  mov rdx, [rbp-1464]
  mov rax, [rdx+16]
  mov rdx, [rbp-1464]
  mov rax, [rdx+24]
  mov rdx, [rbp-1464]
  mov rax, [rdx+32]
  mov rdx, [rbp-1464]
  mov rax, [rdx+40]
  mov rdx, [rbp-1464]
  mov rax, [rdx+48]
  mov rdx, [rbp-1464]
  mov rax, [rdx+56]
  mov rdx, [rbp-1464]
  mov rax, [rdx+64]
  mov rdx, [rbp-1464]
  mov rax, [rdx+72]
  mov rdx, [rbp-1464]
  mov rax, [rdx+80]
  mov rdx, [rbp-1464]
  mov rax, [rdx+88]
  mov rdx, [rbp-1464]
  mov rax, [rdx+96]
  mov rdx, [rbp-1464]
  mov rax, [rdx+104]
  mov rdx, [rbp-1464]
  mov rax, [rdx+112]
  mov rdx, [rbp-1464]
  mov rax, [rdx+120]
  mov rdx, [rbp-1464]
  mov rax, [rdx+128]
  mov rdx, [rbp-1464]
  mov rax, [rdx+136]
  mov rdx, [rbp-1464]
  mov rax, [rdx+144]
  mov rdx, [rbp-1464]
  mov rax, [rdx+152]
  mov rdx, [rbp-1464]
  mov rax, [rdx+160]
  mov qword ptr [rbp-1632], rax
  mov rdx, [rbp-1464]
  mov rax, [rdx+168]
  mov rdx, [rbp-1464]
  mov rax, [rdx+176]
  mov rdx, [rbp-1464]
  mov rax, [rdx+184]
  mov rdx, [rbp-1464]
  mov rax, [rdx+192]
  mov rdx, [rbp-1464]
  mov rax, [rdx+200]
  mov rax, [rbp-1632]
  .L352:
  mov rdx, [rbp-688]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+168]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+176]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+184]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+192]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-680]
  mov rax, [rdx+200]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+200], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-688]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecMetaSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecMetaSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L353:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-200]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecUseSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L354:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-208]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecWarnings
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L355:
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
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-216]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L356:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-232]
  mov rax, [rdx+184]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+192]
  mov rdx, [rbp-232]
  mov rax, [rdx+200]
  mov rax, [rbp-424]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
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
  mov rax, rdx
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L357:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rax, [rbp-224]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L358:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov rax, [rdx+40]
  mov rdx, [rbp-248]
  mov rax, [rdx+48]
  mov rdx, [rbp-248]
  mov rax, [rdx+56]
  mov rdx, [rbp-248]
  mov rax, [rdx+64]
  mov rdx, [rbp-248]
  mov rax, [rdx+72]
  mov rdx, [rbp-248]
  mov rax, [rdx+80]
  mov rdx, [rbp-248]
  mov rax, [rdx+88]
  mov rdx, [rbp-248]
  mov rax, [rdx+96]
  mov rdx, [rbp-248]
  mov rax, [rdx+104]
  mov rdx, [rbp-248]
  mov rax, [rdx+112]
  mov rdx, [rbp-248]
  mov rax, [rdx+120]
  mov rdx, [rbp-248]
  mov rax, [rdx+128]
  mov rdx, [rbp-248]
  mov rax, [rdx+136]
  mov rdx, [rbp-248]
  mov rax, [rdx+144]
  mov rdx, [rbp-248]
  mov rax, [rdx+152]
  mov rdx, [rbp-248]
  mov rax, [rdx+160]
  mov rdx, [rbp-248]
  mov rax, [rdx+168]
  mov rdx, [rbp-248]
  mov rax, [rdx+176]
  mov rdx, [rbp-248]
  mov rax, [rdx+184]
  mov rdx, [rbp-248]
  mov rax, [rdx+192]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+200]
  mov rax, [rbp-448]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+200]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L359:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rdx, [rbp-24]
  mov rax, [rdx+200]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddError
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddError:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L360:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 208
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov rdx, [rbp-256]
  mov rax, [rdx+24]
  mov rdx, [rbp-256]
  mov rax, [rdx+32]
  mov rdx, [rbp-256]
  mov rax, [rdx+40]
  mov rdx, [rbp-256]
  mov rax, [rdx+48]
  mov rdx, [rbp-256]
  mov rax, [rdx+56]
  mov rdx, [rbp-256]
  mov rax, [rdx+64]
  mov rdx, [rbp-256]
  mov rax, [rdx+72]
  mov rdx, [rbp-256]
  mov rax, [rdx+80]
  mov rdx, [rbp-256]
  mov rax, [rdx+88]
  mov rdx, [rbp-256]
  mov rax, [rdx+96]
  mov rdx, [rbp-256]
  mov rax, [rdx+104]
  mov rdx, [rbp-256]
  mov rax, [rdx+112]
  mov rdx, [rbp-256]
  mov rax, [rdx+120]
  mov rdx, [rbp-256]
  mov rax, [rdx+128]
  mov rdx, [rbp-256]
  mov rax, [rdx+136]
  mov rdx, [rbp-256]
  mov rax, [rdx+144]
  mov rdx, [rbp-256]
  mov rax, [rdx+152]
  mov rdx, [rbp-256]
  mov rax, [rdx+160]
  mov rdx, [rbp-256]
  mov rax, [rdx+168]
  mov rdx, [rbp-256]
  mov rax, [rdx+176]
  mov rdx, [rbp-256]
  mov rax, [rdx+184]
  mov rdx, [rbp-256]
  mov rax, [rdx+192]
  mov rdx, [rbp-256]
  mov rax, [rdx+200]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+200], rax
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
  .L361:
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
  .L362:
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
  .L363:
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
  .L364:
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
  .L365:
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
  .L366:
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
  .L367:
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
  .L368:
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
