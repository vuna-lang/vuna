.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii "_"
.section .text
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDefType
vuna_Vunac_x46_Elab_x46_Types_x46_dtDefType:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDefBody
vuna_Vunac_x46_Elab_x46_Types_x46_dtDefBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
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
  lea rax, [rip + rt_zero_ctor]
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
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDefHasBody
vuna_Vunac_x46_Elab_x46_Types_x46_dtDefHasBody:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDefExtern
vuna_Vunac_x46_Elab_x46_Types_x46_dtDefExtern:
  push rbp
  mov rbp, rsp
  sub rsp, 80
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
  lea rax, [rip + rt_zero_ctor]
  .L30:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDefSpan
vuna_Vunac_x46_Elab_x46_Types_x46_dtDefSpan:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_flattenTaggedApp
vuna_Vunac_x46_Elab_x46_Types_x46_flattenTaggedApp:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L40
  .L39:
  cmp qword ptr [rbp-32], 6
  jne .L41
  .L39x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L43
  lea rax, [rip + rt_zero_ctor]
  jmp .L44
  .L43:
  cmp qword ptr [rbp-136], 1
  jne .L45
  .L43x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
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
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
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
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L44:
  jmp .L42
  .L41:
  lea rax, [rip + rt_zero_ctor]
  .L42:
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_instFamilyOf
vuna_Vunac_x46_Elab_x46_Types_x46_instFamilyOf:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_flattenTaggedApp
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_instStoreEmpty
vuna_Vunac_x46_Elab_x46_Types_x46_instStoreEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_instStorePush
vuna_Vunac_x46_Elab_x46_Types_x46_instStorePush:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_instFamilyOf
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  call rt_trap_impossible
  .L56:
  .L54:
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-232]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_instStoreFamily
vuna_Vunac_x46_Elab_x46_Types_x46_instStoreFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L57:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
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
  jne .L58
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  jmp .L59
  .L58:
  cmp qword ptr [rbp-80], 0
  jne .L60
  .L58x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L61
  .L60:
  call rt_trap_impossible
  .L61:
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_pendingEmpty
vuna_Vunac_x46_Elab_x46_Types_x46_pendingEmpty:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_pendingPush
vuna_Vunac_x46_Elab_x46_Types_x46_pendingPush:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_push
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_pendingPop
vuna_Vunac_x46_Elab_x46_Types_x46_pendingPop:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L63:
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
  jne .L64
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
  jmp .L65
  .L64:
  cmp qword ptr [rbp-56], 0
  jne .L66
  .L64x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_pendingReplace
vuna_Vunac_x46_Elab_x46_Types_x46_pendingReplace:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L68:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Container_x46_Queue_x46_fromList
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_pendingListOf
vuna_Vunac_x46_Elab_x46_Types_x46_pendingListOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_Queue_x46_toList
.globl vuna_Vunac_x46_Elab_x46_Types_x46_pendingCountOf
vuna_Vunac_x46_Elab_x46_Types_x46_pendingCountOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L70:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_size
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vunac_x46_Elab_x46_Types_x46_idAllocNext
vuna_Vunac_x46_Elab_x46_Types_x46_idAllocNext:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L71:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_idAllocTake
vuna_Vunac_x46_Elab_x46_Types_x46_idAllocTake:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L72:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_retryLast
vuna_Vunac_x46_Elab_x46_Types_x46_retryLast:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L73:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rdx, [rbp-16]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vunac_x46_Elab_x46_Types_x46_retryRecord
vuna_Vunac_x46_Elab_x46_Types_x46_retryRecord:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L74:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_passMarkerInitial
vuna_Vunac_x46_Elab_x46_Types_x46_passMarkerInitial:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_passIdle
vuna_Vunac_x46_Elab_x46_Types_x46_passIdle:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-32], rdx
  .L75:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, rsi
  jne .L76
  xor rax, rax
  mov r11, [rbp-56]
  mov r10, [rbp-32]
  cmp r11, r10
  sete al
  jmp .L77
  .L76:
  mov rax, 0
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_queueOf
vuna_Vunac_x46_Elab_x46_Types_x46_queueOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L78:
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
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_idsOf
vuna_Vunac_x46_Elab_x46_Types_x46_idsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L79:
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_retryOf
vuna_Vunac_x46_Elab_x46_Types_x46_retryOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L80:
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
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_passOf
vuna_Vunac_x46_Elab_x46_Types_x46_passOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L81:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_setQueue
vuna_Vunac_x46_Elab_x46_Types_x46_setQueue:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_setRetry
vuna_Vunac_x46_Elab_x46_Types_x46_setRetry:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L83:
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
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_setPass
vuna_Vunac_x46_Elab_x46_Types_x46_setPass:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L84:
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_storeAddConstraint
vuna_Vunac_x46_Elab_x46_Types_x46_storeAddConstraint:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L85:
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
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Elab_x46_Types_x46_idAllocTake
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_pendingPush
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_csEmpty
vuna_Vunac_x46_Elab_x46_Types_x46_csEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_pendingEmpty]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_passMarkerInitial]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutNext
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutNext:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L86:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutClausesTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutClausesTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L87:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDefs
vuna_Vunac_x46_Elab_x46_Types_x46_ecDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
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
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutGlobalsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L89:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecSetGlobalsComplete
vuna_Vunac_x46_Elab_x46_Types_x46_ecSetGlobalsComplete:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L90:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecInstList
vuna_Vunac_x46_Elab_x46_Types_x46_ecInstList:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L91:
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecInstsFamily
vuna_Vunac_x46_Elab_x46_Types_x46_ecInstsFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L92:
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
  mov rdi, [rbp-112]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_instStoreFamily
.globl vuna_Vunac_x46_Elab_x46_Types_x46_bucketCount
vuna_Vunac_x46_Elab_x46_Types_x46_bucketCount:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L94
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_bucketCount
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L94:
  cmp qword ptr [rbp-32], 0
  jne .L96
  .L94x:
  mov rax, 0
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_instNamesEq
vuna_Vunac_x46_Elab_x46_Types_x46_instNamesEq:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L99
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
  jne .L101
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
  je .L103
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L98
  .L103:
  mov rax, 0
  .L104:
  jmp .L102
  .L101:
  cmp qword ptr [rbp-72], 0
  jne .L105
  .L101x:
  mov rax, 0
  jmp .L106
  .L105:
  call rt_trap_impossible
  .L106:
  .L102:
  jmp .L100
  .L99:
  cmp qword ptr [rbp-40], 0
  jne .L107
  .L99x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L109
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L110
  .L109:
  cmp qword ptr [rbp-104], 0
  jne .L111
  .L109x:
  mov rax, 1
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L110:
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_hasInstKey
vuna_Vunac_x46_Elab_x46_Types_x46_hasInstKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L113:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L114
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
  je .L116
  mov rax, 1
  jmp .L117
  .L116:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L113
  .L117:
  jmp .L115
  .L114:
  cmp qword ptr [rbp-40], 0
  jne .L118
  .L114x:
  mov rax, 0
  jmp .L119
  .L118:
  call rt_trap_impossible
  .L119:
  .L115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_hasInstSym
vuna_Vunac_x46_Elab_x46_Types_x46_hasInstSym:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L120:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L121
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
  je .L123
  mov rax, 1
  jmp .L124
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L120
  .L124:
  jmp .L122
  .L121:
  cmp qword ptr [rbp-40], 0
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecEmpty
vuna_Vunac_x46_Elab_x46_Types_x46_ecEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_instStoreEmpty]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_csEmpty]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-224], rax
  mov rax, 0
  mov qword ptr [rbp-232], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-272], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rdi, 200
  call rt_alloc_fast
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+136], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+144], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+152], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+160], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+168], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+176], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+184], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+192], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_prefixUntilId
vuna_Vunac_x46_Elab_x46_Types_x46_prefixUntilId:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L128:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L129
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
  jne .L131
  lea rax, [rip + rt_zero_ctor]
  jmp .L132
  .L131:
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_prefixUntilId
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L132:
  jmp .L130
  .L129:
  cmp qword ptr [rbp-40], 0
  jne .L133
  .L129x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L134
  .L133:
  call rt_trap_impossible
  .L134:
  .L130:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_solsDelta
vuna_Vunac_x46_Elab_x46_Types_x46_solsDelta:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L135:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L136
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_prefixUntilId
  .L136:
  cmp qword ptr [rbp-40], 0
  jne .L138
  .L136x:
  mov rax, [rbp-24]
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L137:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_explicitPiArity
vuna_Vunac_x46_Elab_x46_Types_x46_explicitPiArity:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L141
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
  je .L143
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L140
  .L143:
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_explicitPiArity
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L141:
  mov rax, 0
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_anyNonVarArg
vuna_Vunac_x46_Elab_x46_Types_x46_anyNonVarArg:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L146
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
  jne .L148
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
  jmp .L145
  .L148:
  mov rax, 1
  .L149:
  jmp .L147
  .L146:
  cmp qword ptr [rbp-32], 0
  jne .L150
  .L146x:
  mov rax, 0
  jmp .L151
  .L150:
  call rt_trap_impossible
  .L151:
  .L147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutCtorTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutCtorTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L152:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutMetaSpans
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutMetaSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+192]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutUseSpans
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L154:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutWarnings
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L155:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth
vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L156:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxBind
vuna_Vunac_x46_Elab_x46_Types_x46_ctxBind:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L157:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-48]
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
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-56]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-72]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxBindValue
vuna_Vunac_x46_Elab_x46_Types_x46_ctxBindValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L158:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-152], rax
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxLookupAt
vuna_Vunac_x46_Elab_x46_Types_x46_ctxLookupAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L159:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L160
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
  je .L162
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
  jmp .L163
  .L162:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L159
  .L163:
  jmp .L161
  .L160:
  cmp qword ptr [rbp-48], 0
  jne .L164
  .L160x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L165
  .L164:
  call rt_trap_impossible
  .L165:
  .L161:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxLookup
vuna_Vunac_x46_Elab_x46_Types_x46_ctxLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L166:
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
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ctxLookupAt
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnvAt
vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnvAt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L167:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L168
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnvAt
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L169
  .L168:
  cmp qword ptr [rbp-48], 0
  jne .L170
  .L168x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L171
  .L170:
  call rt_trap_impossible
  .L171:
  .L169:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnv
vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L172:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L173
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+32]
  jmp .L174
  .L173:
  cmp qword ptr [rbp-40], 0
  jne .L175
  .L173x:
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
  jmp .L176
  .L175:
  call rt_trap_impossible
  .L176:
  .L174:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_refineLookup
vuna_Vunac_x46_Elab_x46_Types_x46_refineLookup:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L177:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L178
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
  jne .L180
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
  jmp .L181
  .L180:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L177
  .L181:
  jmp .L179
  .L178:
  cmp qword ptr [rbp-40], 0
  jne .L182
  .L178x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  .L179:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineAlt
vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_refineAlt
.globl vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
vuna_Vunac_x46_Elab_x46_Types_x46_refineValue:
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
  .L184:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L185
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L186
  .L185:
  test r12, r12
  jg .L187
  .L185x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L188
  .L187:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L189
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L191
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L193
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r11, [rdi]
  call r11
  jmp .L194
  .L193:
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L194:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineLookup
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L195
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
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
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  .L195:
  cmp qword ptr [rbp-176], 0
  jne .L197
  .L195x:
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
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L196:
  jmp .L192
  .L191:
  cmp qword ptr [rbp-88], 1
  jne .L199
  .L191x:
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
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
  jne .L201
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r11, [rdi]
  call r11
  jmp .L202
  .L201:
  mov rax, [rbp-320]
  push rax
  mov rax, [rbp-312]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-304]
  call rt_apply
  add rsp, 16
  .L202:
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
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L192:
  jmp .L190
  .L189:
  cmp rbx, 6
  jne .L203
  .L189x:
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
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
  jne .L205
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r11, [rdi]
  call r11
  jmp .L206
  .L205:
  mov rax, [rbp-416]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L206:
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
  jmp .L204
  .L203:
  cmp rbx, 5
  jne .L207
  .L203x:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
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
  jmp .L208
  .L207:
  cmp rbx, 7
  jne .L209
  .L207x:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineAlt_3]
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
  jne .L211
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov r11, [rdi]
  call r11
  jmp .L212
  .L211:
  mov rax, [rbp-608]
  push rax
  mov rax, [rbp-600]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-592]
  call rt_apply
  add rsp, 16
  .L212:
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
  jmp .L210
  .L209:
  cmp rbx, 8
  jne .L213
  .L209x:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineProj
  add rsp, 16
  jmp .L214
  .L213:
  cmp rbx, 12
  jne .L215
  .L213x:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineClo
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_refineClo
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
  jmp .L216
  .L215:
  cmp rbx, 4
  jne .L217
  .L215x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-912], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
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
  jne .L219
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov r11, [rdi]
  call r11
  jmp .L220
  .L219:
  mov rax, [rbp-936]
  push rax
  mov rax, [rbp-928]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-920]
  call rt_apply
  add rsp, 16
  .L220:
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
  jmp .L218
  .L217:
  test rbx, rbx
  jne .L221
  .L217x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L222
  .L221:
  cmp rbx, 1
  jne .L223
  .L221x:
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
  jmp .L224
  .L223:
  cmp rbx, 2
  jne .L225
  .L223x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L226
  .L225:
  cmp rbx, 9
  jne .L227
  .L225x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L228
  .L227:
  cmp rbx, 14
  jne .L229
  .L227x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L230
  .L229:
  cmp rbx, 10
  jne .L231
  .L229x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L232
  .L231:
  cmp rbx, 11
  jne .L233
  .L231x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L234
  .L233:
  cmp rbx, 13
  jne .L235
  .L233x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L236
  .L235:
  call rt_trap_impossible
  .L236:
  .L234:
  .L232:
  .L230:
  .L228:
  .L226:
  .L224:
  .L222:
  .L218:
  .L216:
  .L214:
  .L210:
  .L208:
  .L204:
  .L190:
  .L188:
  .L186:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_refineAlt
vuna_Vunac_x46_Elab_x46_Types_x46_refineAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L237:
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L238
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r11, [rdi]
  call r11
  jmp .L239
  .L238:
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L239:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_refineClo
vuna_Vunac_x46_Elab_x46_Types_x46_refineClo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L240:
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L241
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L242
  .L241:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L242:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_refineProj
vuna_Vunac_x46_Elab_x46_Types_x46_refineProj:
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
  .L243:
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L244
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_argAt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L246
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
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
  .L246:
  cmp qword ptr [rbp-112], 0
  jne .L248
  .L246x:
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
  jmp .L249
  .L248:
  call rt_trap_impossible
  .L249:
  .L247:
  jmp .L245
  .L244:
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
  .L245:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_refinedEnv
vuna_Vunac_x46_Elab_x46_Types_x46_refinedEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L251
  mov rax, [rbp-24]
  jmp .L252
  .L251:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L253
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L254
  .L253:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L254:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxRefine
vuna_Vunac_x46_Elab_x46_Types_x46_ctxRefine:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L255:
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
  mov rdi, [rbp-80]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_refinedEnv
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_evalCtx
vuna_Vunac_x46_Elab_x46_Types_x46_evalCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L256:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
.globl vuna_Vunac_x46_Elab_x46_Types_x46_varTypeValue
vuna_Vunac_x46_Elab_x46_Types_x46_varTypeValue:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L257:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_shift
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
.globl vuna_Vunac_x46_Elab_x46_Types_x46_emptyCtx
vuna_Vunac_x46_Elab_x46_Types_x46_emptyCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_errAt
vuna_Vunac_x46_Elab_x46_Types_x46_errAt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L258:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_rawAt
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutDefTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L260:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L261:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope:
  push rbp
  mov rbp, rsp
  sub rsp, 64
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
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType:
  push rbp
  mov rbp, rsp
  sub rsp, 64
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
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctorResultIndexed
vuna_Vunac_x46_Elab_x46_Types_x46_ctorResultIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L264:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_resultSpine
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_anyNonVarArg
.globl vuna_Vunac_x46_Elab_x46_Types_x46_anyCtorIndexed
vuna_Vunac_x46_Elab_x46_Types_x46_anyCtorIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L265:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L266
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctorResultIndexed
  test rax, rax
  je .L268
  mov rax, 1
  jmp .L269
  .L268:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L265
  .L269:
  jmp .L267
  .L266:
  cmp qword ptr [rbp-32], 0
  jne .L270
  .L266x:
  mov rax, 0
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  .L267:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtFieldName
vuna_Vunac_x46_Elab_x46_Types_x46_dtFieldName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L272:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L273:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_memDataNameIn
vuna_Vunac_x46_Elab_x46_Types_x46_memDataNameIn:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L274:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L275
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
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
  je .L277
  mov rax, 1
  jmp .L278
  .L277:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L274
  .L278:
  jmp .L276
  .L275:
  cmp qword ptr [rbp-40], 0
  jne .L279
  .L275x:
  mov rax, 0
  jmp .L280
  .L279:
  call rt_trap_impossible
  .L280:
  .L276:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataParams
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataParams:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L281:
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L282:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_familyIndexed
vuna_Vunac_x46_Elab_x46_Types_x46_familyIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L283:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_anyCtorIndexed
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam285
vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam285:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_explicitPiArity
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf
vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L284:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_familyIndexed
  xor rax, 1
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam285_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_lam287
vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_lam287:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs
vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L286:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_lam287_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctorTblOfDatas
vuna_Vunac_x46_Elab_x46_Types_x46_ctorTblOfDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L288:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataKind
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataKind:
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataLinear
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L290:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataFields
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataFields:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L291:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtDataIsRecord
vuna_Vunac_x46_Elab_x46_Types_x46_dtDataIsRecord:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L292:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName
vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L293:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtInstName
vuna_Vunac_x46_Elab_x46_Types_x46_dtInstName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L294:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtInstSym
vuna_Vunac_x46_Elab_x46_Types_x46_dtInstSym:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L295:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_allBucketsMatch_lam299
vuna_Vunac_x46_Elab_x46_Types_x46_allBucketsMatch_lam299:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_instFamilyOf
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_allBucketsMatch
vuna_Vunac_x46_Elab_x46_Types_x46_allBucketsMatch:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L296:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L297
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
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Types_x46_allBucketsMatch_lam299]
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_instNamesEq
  test rax, rax
  je .L300
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L296
  .L300:
  mov rax, 0
  .L301:
  jmp .L298
  .L297:
  cmp qword ptr [rbp-40], 0
  jne .L302
  .L297x:
  mov rax, 1
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecInstsAudit
vuna_Vunac_x46_Elab_x46_Types_x46_ecInstsAudit:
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  call vuna_Vunac_x46_Elab_x46_Types_x46_bucketCount
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L305
  mov rdi, [rbp-264]
  mov rsi, [rbp-248]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_allBucketsMatch
  .L305:
  mov rax, 0
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtInstKey
vuna_Vunac_x46_Elab_x46_Types_x46_dtInstKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L307:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtInstTele
vuna_Vunac_x46_Elab_x46_Types_x46_dtInstTele:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L308:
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
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtInstCtx
vuna_Vunac_x46_Elab_x46_Types_x46_dtInstCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L309:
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
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecNext
vuna_Vunac_x46_Elab_x46_Types_x46_ecNext:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L310:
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
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecSols
vuna_Vunac_x46_Elab_x46_Types_x46_ecSols:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L311:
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDefsRev
vuna_Vunac_x46_Elab_x46_Types_x46_ecDefsRev:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L312:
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
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L313:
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
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDataTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecDataTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L314:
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
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDepthRuns
vuna_Vunac_x46_Elab_x46_Types_x46_ecDepthRuns:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov qword ptr [rbp-72], rax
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
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_newMeta
vuna_Vunac_x46_Elab_x46_Types_x46_newMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L316:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecNext
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDepthRuns
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L317
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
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
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L318
  .L317:
  cmp qword ptr [rbp-64], 1
  jne .L319
  .L317x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  cmp rax, [rbp-40]
  jne .L321
  mov rax, [rbp-48]
  jmp .L322
  .L321:
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L322:
  jmp .L320
  .L319:
  call rt_trap_impossible
  .L320:
  .L318:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdi, 200
  call rt_alloc_fast
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+48]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+56]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+64]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+72]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+80]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+88]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+96]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+104]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+112]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+120]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+128]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+136]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+144]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+152]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+160]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+168]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+176]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+184]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+192]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecGoals
vuna_Vunac_x46_Elab_x46_Types_x46_ecGoals:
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
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddGoal
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L324:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecGoals
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecLocals
vuna_Vunac_x46_Elab_x46_Types_x46_ecLocals:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L325:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddLocal
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddLocal:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L326:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecLocals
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ctxRecordBinder
vuna_Vunac_x46_Elab_x46_Types_x46_ctxRecordBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L327:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L328
  mov rax, [rbp-40]
  jmp .L329
  .L328:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L330
  mov rax, 1
  jmp .L331x
  .L330:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_eq
  .L331:
  test rax, rax
  je .L332
  .L331x:
  mov rax, 1
  jmp .L333x
  .L332:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_isSpanEmpty
  .L333:
  test rax, rax
  je .L334
  .L333x:
  mov rax, [rbp-40]
  jmp .L335
  .L334:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L336
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecAddLocal
  .L336:
  cmp qword ptr [rbp-112], 0
  jne .L338
  .L336x:
  mov rax, [rbp-40]
  jmp .L339
  .L338:
  call rt_trap_impossible
  .L339:
  .L337:
  .L335:
  .L329:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecInsts
vuna_Vunac_x46_Elab_x46_Types_x46_ecInsts:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddInstRaw
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddInstRaw:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L341:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecInsts
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_instStorePush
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddInst
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddInst:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L342:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_hasInstKey
  test rax, rax
  je .L343
  mov rax, [rbp-16]
  jmp .L344
  .L343:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecAddInstRaw
  .L344:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecClasses
vuna_Vunac_x46_Elab_x46_Types_x46_ecClasses:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rax, [rbp-112]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddClass
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddClass:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L346:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L347:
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
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPendingList
vuna_Vunac_x46_Elab_x46_Types_x46_ecPendingList:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L348:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_queueOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_pendingListOf
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPendingCount
vuna_Vunac_x46_Elab_x46_Types_x46_ecPendingCount:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L349:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_queueOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_pendingCountOf
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecNextConstraintId
vuna_Vunac_x46_Elab_x46_Types_x46_ecNextConstraintId:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L350:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_idsOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_idAllocNext
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPopPending
vuna_Vunac_x46_Elab_x46_Types_x46_ecPopPending:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L351:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_queueOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_pendingPop
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L352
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_setQueue
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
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
  jmp .L353
  .L352:
  cmp qword ptr [rbp-56], 0
  jne .L354
  .L352x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L355
  .L354:
  call rt_trap_impossible
  .L355:
  .L353:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPushPending
vuna_Vunac_x46_Elab_x46_Types_x46_ecPushPending:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L356:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Types_x46_queueOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_pendingPush
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_setQueue
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutPending
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutPending:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L357:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_pendingReplace
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_setQueue
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddConstraint
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddConstraint:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L358:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_storeAddConstraint
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecTriedAt
vuna_Vunac_x46_Elab_x46_Types_x46_ecTriedAt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L359:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_retryOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_retryLast
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecRecordTried
vuna_Vunac_x46_Elab_x46_Types_x46_ecRecordTried:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L360:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_retryOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_retryRecord
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_setRetry
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L361:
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
  mov rax, [rbp-128]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddDef
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddDef:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L362:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_memDataNameIn
  test rax, rax
  je .L363
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl
  jmp .L364
  .L363:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L364:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, 200
  call rt_alloc_fast
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefsRev
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+104]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+112]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+120]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+128]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+136]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+144]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+152]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+160]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+168]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+176]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+184]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+192]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecRemoveDefTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecRemoveDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L365:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_remove
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 200
  call rt_alloc_fast
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+80]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+88]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+104]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+112]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+120]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+128]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+136]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+144]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+152]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+160]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+168]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+176]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+184]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+192]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecGlobalsTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecGlobalsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rax, [rbp-136]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecSolTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecSolTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rax, [rbp-144]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsP
vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsP:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L368:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSols
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDepthRuns
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_solsOf
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutSols
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutSols:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L369:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSols
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_solsDelta
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, 200
  call rt_alloc_fast
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+104]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+120]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+128]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+136]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+144]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+152]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+160]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+168]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+176]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+184]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-96]
  mov rax, [rdx+192]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsCountOf
vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsCountOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L370:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_size
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecPutPassMarker
vuna_Vunac_x46_Elab_x46_Types_x46_ecPutPassMarker:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L371:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_idsOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_idAllocNext
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsCountOf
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
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-64]
  call vuna_Vunac_x46_Elab_x46_Types_x46_setPass
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecPutConstraints
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecDictPassIdle
vuna_Vunac_x46_Elab_x46_Types_x46_ecDictPassIdle:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L372:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecConstraints
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_passOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_idsOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_idAllocNext
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsCountOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_passIdle
.globl vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
vuna_Vunac_x46_Elab_x46_Types_x46_forceVal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L373:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_force
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorTbl
vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L374:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rax, [rbp-168]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorFamily
vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L375:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+192]
  mov rax, [rbp-176]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecHasLinear
vuna_Vunac_x46_Elab_x46_Types_x46_ecHasLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L376:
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
  mov rax, [rbp-184]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddData
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddData:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L377:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dataCtorPairs
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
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
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDataTbl
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-136]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdi, 200
  call rt_alloc_fast
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+40]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+48]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorFamily
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctorFamilyEntryOf
  mov qword ptr [rbp-368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-168]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataLinear
  test rax, rax
  je .L378
  mov rax, 1
  jmp .L379
  .L378:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecHasLinear
  .L379:
  mov rdx, [rbp-168]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+168]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+176]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+184]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-160]
  mov rax, [rdx+192]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-168]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecMetaSpans
vuna_Vunac_x46_Elab_x46_Types_x46_ecMetaSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L380:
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
  mov rax, [rbp-192]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecUseSpans
vuna_Vunac_x46_Elab_x46_Types_x46_ecUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L381:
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
  mov rax, [rbp-200]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecWarnings
vuna_Vunac_x46_Elab_x46_Types_x46_ecWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L382:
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
  mov rax, [rbp-208]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddWarning
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddWarning:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L383:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecWarnings
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecPutWarnings
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecCounters
vuna_Vunac_x46_Elab_x46_Types_x46_ecCounters:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L384:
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
  mov rax, [rbp-216]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecBump
vuna_Vunac_x46_Elab_x46_Types_x46_ecBump:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L385:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecCounters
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
  mov rax, rdx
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
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecErrors
vuna_Vunac_x46_Elab_x46_Types_x46_ecErrors:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L386:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_ecAddError
vuna_Vunac_x46_Elab_x46_Types_x46_ecAddError:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L387:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 200
  call rt_alloc_fast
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
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecErrors
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+192], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgDatas
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L388:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgDefs
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L389:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgGoals
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgGoals:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L390:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgSols
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgSols:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L391:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgGlobals
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L392:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgInsts
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgInsts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L393:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgClasses
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgClasses:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L394:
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
.globl vuna_Vunac_x46_Elab_x46_Types_x46_dtProgWarnings
vuna_Vunac_x46_Elab_x46_Types_x46_dtProgWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L395:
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
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorType
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorType:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue
vuna_gv_Vunac_x46_Elab_x46_Types_x46_refineValue:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_refineValue
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtInstSym
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDefName
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDefName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtDefName
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstKey
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstKey:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtInstKey
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtClassName
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtClassName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtClassName
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDataName
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDataName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
.globl vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtFieldName
vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtFieldName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtFieldName
.section .note.GNU-stack,"",@progbits
