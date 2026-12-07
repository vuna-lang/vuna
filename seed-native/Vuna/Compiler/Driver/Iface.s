.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 32
  .ascii "vuna-iface-hash 17 (user macros)"
.Llit_1:
  .quad 1
  .ascii ":"
.Llit_2:
  .quad 7
  .ascii "missing"
.Llit_3:
  .quad 1
  .ascii "|"
.Llit_4:
  .quad 0
  .ascii ""
.Llit_5:
  .quad 19
  .ascii "missing-from-iface "
.Llit_6:
  .quad 4
  .ascii " -> "
.Llit_7:
  .quad 8
  .ascii "unowned "
.Llit_8:
  .quad 10
  .ascii "vuna_seal_"
.Llit_9:
  .quad 7
  .ascii "iface: "
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPackageOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPackageOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msIfaceHashOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msIfaceHashOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msSourceOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msSourceOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImportsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImportsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImplicitImportsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImplicitImportsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msExportsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msExportsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msFixitiesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msFixitiesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msMacrosOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msMacrosOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPreparedOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPreparedOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msDefLocsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msDefLocsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_lookupDefLoc
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_lookupDefLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L16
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
  call rt_trap_impossible
  .L19:
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L21
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  jmp .L22
  .L21:
  cmp qword ptr [rbp-40], 0
  jne .L23
  .L21x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_lookupDefLoc
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L25
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L27
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+32]
  mov rax, [rbp-232]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-288], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L28
  .L27:
  cmp rbx, 1
  jne .L29
  .L27x:
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+24]
  mov rax, [rbp-304]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L30
  .L29:
  cmp rbx, 2
  jne .L31
  .L29x:
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+32]
  mov rax, [rbp-360]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L32
  .L31:
  call rt_trap_impossible
  .L32:
  .L30:
  .L28:
  jmp .L26
  .L25:
  cmp qword ptr [rbp-88], 0
  jne .L33
  .L25x:
  mov rax, [rbp-24]
  jmp .L34
  .L33:
  call rt_trap_impossible
  .L34:
  .L26:
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansState
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansState:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L35:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansDef_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L36
  mov rsi, [rbp-64]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L37
  .L36:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L37:
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedGlobals
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedInsts
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedClasses
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedOpaque
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-352], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansState
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansState:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansState
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpans
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L38:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_restoreDefLocsSpansState_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L40
  lea rax, [rip + rt_zero_ctor]
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 1
  jne .L42
  .L40x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L44
  mov rsi, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L45
  .L44:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L45:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L43
  .L42:
  call rt_trap_impossible
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocLE
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocLE:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L46:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp rt_str_le
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocLE
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocLE:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocLE
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocsOfDefs
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocsOfDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L47:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocLE_2]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocOf_2]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_sortBy
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defViewName
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defViewName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L50:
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
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedForModule
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedForModule:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L51:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleDeclsOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_moduleTerminationContext
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_setPrepared
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_setPrepared:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-240], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_setDefLocs
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_setDefLocs:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L53:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hasLocName
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hasLocName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L54:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hasLocName
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hasLocName:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hasLocName
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_mergeDefLocsFrom
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_mergeDefLocsFrom:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L56
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L58
  mov rax, [rbp-24]
  jmp .L59
  .L58:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hasLocName_2]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L60
  mov rsi, [rbp-144]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L61
  .L60:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L61:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L62
  mov rax, [rbp-24]
  jmp .L63
  .L62:
  mov rdi, [rbp-176]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_setDefLocs
  .L63:
  .L59:
  jmp .L57
  .L56:
  cmp qword ptr [rbp-40], 0
  jne .L64
  .L56x:
  mov rax, [rbp-24]
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
  .L57:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ifaceHashVersion
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ifaceHashVersion:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashTextStrong
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashTextStrong:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L66:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentKey
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_shaText
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_shaText:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L67:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L68:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentAddress
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L69:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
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
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_flatParts
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_flatParts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L70:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L71
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_flatParts
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L71:
  cmp qword ptr [rbp-32], 0
  jne .L73
  .L71x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  call rt_trap_impossible
  .L74:
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_digestParts
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_digestParts:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L75:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_flatParts
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_strConcatMany
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_shaText
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depMissingHash
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depMissingHash:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortTextPairs_lam77
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortTextPairs_lam77:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, [rip + rt_caf_Ord_e1b91898e9633cdf_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x60__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortTextPairs
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortTextPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L76:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortTextPairs_lam77_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_sortBy
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText_lam79
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText_lam79:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L80
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L81
  .L80:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L81:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L78:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText_lam79]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortTextPairs
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDefView
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDefView:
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
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encMaybe
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefView
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefView:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L83:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L84
  lea rax, [rip + rt_zero_ctor]
  jmp .L85
  .L84:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  .L85:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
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
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDefView
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDefView:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDefView
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defViewName
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defViewName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defViewName
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefView
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefView:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefView
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefs
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L86:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDefView_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L87
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L88
  .L87:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L88:
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defViewName_1]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefView_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L89
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L90
  .L89:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L90:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOpaque_lam94
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOpaque_lam94:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOpaque
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOpaque:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L91:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L92
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L93
  .L92:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L93:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOpaque_lam94_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDatas_lam98
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDatas_lam98:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDatas
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L95:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encDtData_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L96
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L97
  .L96:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L97:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDatas_lam98_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashInsts
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashInsts:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L99:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encDtInstSem_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L100
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L101
  .L100:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L101:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstKey_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashClasses_lam105
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashClasses_lam105:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashClasses
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashClasses:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L102:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encDtClassSem_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L103
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L104
  .L103:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L104:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashClasses_lam105_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encGlobal
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encGlobal
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encGlobal:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encGlobal
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashGlobals_lam110
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashGlobals_lam110:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashGlobals
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L107:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encGlobal_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L108
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L109
  .L108:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L109:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashGlobals_lam110_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_exportKeyOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_exportKeyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rsi, [rdx]
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rsi, [rdx+16]
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rsi, [rdx+24]
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_exportKeyOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_exportKeyOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_exportKeyOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashExports
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashExports:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L112:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encExportEntry_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L113
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L114
  .L113:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L114:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_exportKeyOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashFixities
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashFixities:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L115:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L116
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L117
  .L116:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L117:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashMacros
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashMacros:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L118:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L119
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L120
  .L119:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L120:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_macroName_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sortByText
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashRecords
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashRecords:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L121:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encRecordMeta_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L122
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L123
  .L122:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L123:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashImports
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashImports:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L124:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L125
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L126
  .L125:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L126:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_payloadDigest
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleHashes
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleHashes:
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L127:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Load_x46_opaqueBaseName_1]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedOpaqueOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashImports
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashImports
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashFixities
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashMacros
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashRecords
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashExports
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDatas
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedGlobals
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashGlobals
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedInsts
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashInsts
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedClasses
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashClasses
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedOpaqueOf
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOpaque
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashDefs
  mov qword ptr [rbp-256], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ifaceHashVersion]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-560], rdx
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_digestParts
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOfIface
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOfIface:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L128:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPackageOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImportsOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImplicitImportsOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msFixitiesOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msMacrosOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msExportsOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
  mov qword ptr [rbp-88], rax
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleHashes
  add rsp, 32
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_tblOwner
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_tblOwner:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L129:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-24]
  mov rcx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_prefixOwner
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_prefixOwner:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L130:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_modulePrefixOfName
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L131
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L132
  .L131:
  lea rax, [rip + rt_zero_ctor]
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L133:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_tblOwner
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L134
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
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
  jmp .L135
  .L134:
  cmp qword ptr [rbp-64], 0
  jne .L136
  .L134x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L138
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_prefixOwner
  .L138:
  lea rax, [rip + rt_zero_ctor]
  .L139:
  jmp .L137
  .L136:
  call rt_trap_impossible
  .L137:
  .L135:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataOwnerOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_tblOwner
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L141
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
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
  jmp .L142
  .L141:
  cmp qword ptr [rbp-64], 0
  jne .L143
  .L141x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L145
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_prefixOwner
  .L145:
  lea rax, [rip + rt_zero_ctor]
  .L146:
  jmp .L144
  .L143:
  call rt_trap_impossible
  .L144:
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs_lam150
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs_lam150:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L148
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs_lam150]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L148:
  cmp qword ptr [rbp-32], 0
  jne .L151
  .L148x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorOwnerOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_tblOwner
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L154
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataOwnerOf
  .L154:
  cmp qword ptr [rbp-64], 0
  jne .L156
  .L154x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L157
  .L156:
  call rt_trap_impossible
  .L157:
  .L155:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statePreludeNames
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statePreludeNames:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeNames]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_internalIntrinsicNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_globalOwnerOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_globalOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L158:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statePreludeNames]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L159
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L161
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L162
  .L161:
  cmp qword ptr [rbp-40], 0
  jne .L163
  .L161x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataOwnerOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L165
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L166
  .L165:
  cmp qword ptr [rbp-80], 0
  jne .L167
  .L165x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorOwnerOf
  .L167:
  call rt_trap_impossible
  .L168:
  .L166:
  jmp .L164
  .L163:
  call rt_trap_impossible
  .L164:
  .L162:
  .L160:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ownerIndexOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ownerIndexOf:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L169:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorFamilyPairs
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L170:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L171
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L172
  .L171:
  cmp qword ptr [rbp-40], 0
  jne .L173
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L174
  .L173:
  call rt_trap_impossible
  .L174:
  .L172:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwnerGo
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwnerGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L175:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L176
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L178
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L179
  .L178:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L179:
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L180
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L175
  .L180:
  cmp qword ptr [rbp-96], 1
  jne .L182
  .L180x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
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
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-160]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-32], rax
  jmp .L175
  .L182:
  call rt_trap_impossible
  .L183:
  .L181:
  jmp .L177
  .L176:
  cmp qword ptr [rbp-48], 0
  jne .L184
  .L176x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L185
  .L184:
  call rt_trap_impossible
  .L185:
  .L177:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBucket
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBucket:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L186:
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
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_reverse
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBucket
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBucket:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBucket
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBuckets
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBuckets:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L187:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBucket_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L188:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwnerGo
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_reverseBuckets
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam190
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam190:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataOwnerOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam191
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam191:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam192
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam192:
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
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_globalOwnerOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam193
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam193:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam194
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam194:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L189:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgSols
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam190]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam191]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDefs
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam192]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGlobals
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam193]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgInsts
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf_lam194]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgClasses
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_partitionByOwner
  mov qword ptr [rbp-216], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cpOfModule
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cpOfModule:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L195:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_bucketOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgSols
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-264], rax
  mov rax, 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-344]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedOfProgramWithRigs
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_freezeCachedProgram
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_withCachedOpaque
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sourceOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sourceOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L197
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
  je .L199
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L200
  .L199:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L196
  .L200:
  jmp .L198
  .L197:
  cmp qword ptr [rbp-40], 0
  jne .L201
  .L197x:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L202
  .L201:
  call rt_trap_impossible
  .L202:
  .L198:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNameOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L203:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNameOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNameOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNameOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNamesOfModule
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNamesOfModule:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L204:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNameOf_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOfImportName
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOfImportName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L205:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_lookupPair
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L206
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L207
  .L206:
  cmp qword ptr [rbp-40], 0
  jne .L208
  .L206x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depMissingHash]
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L207:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depHashesOf_lam211
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depHashesOf_lam211:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_hashOfImportName
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depHashesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depHashesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L210:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depHashesOf_lam211]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_importNamesOfModule
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cleanStateOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cleanStateOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L213
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L215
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L216
  .L215:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L212
  .L216:
  jmp .L214
  .L213:
  cmp qword ptr [rbp-40], 0
  jne .L217
  .L213x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L218
  .L217:
  call rt_trap_impossible
  .L218:
  .L214:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L219:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cleanStateOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L220
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_unitOwnersOfCached
  .L220:
  cmp qword ptr [rbp-56], 0
  jne .L222
  .L220x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleDeclsOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_unitOwnersOfDecls
  .L222:
  call rt_trap_impossible
  .L223:
  .L221:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_mkStateBase
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_mkStateBase:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L224:
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cleanStateOf
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L225
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  jmp .L226
  .L225:
  cmp qword ptr [rbp-104], 0
  jne .L227
  .L225x:
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleOpaqueOf
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cpOfModule
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Records_x46_recordsOfDecls
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-312], rax
  sub rsp, 8
  mov rax, [rbp-312]
  push rax
  mov rax, [rbp-304]
  push rax
  mov rax, [rbp-288]
  push rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-240]
  mov rcx, [rbp-256]
  mov r8, [rbp-272]
  mov r9, [rbp-280]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleHashes
  add rsp, 32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_sourceOf
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defLocsOfDefs
  mov qword ptr [rbp-480], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  jmp .L228
  .L227:
  call rt_trap_impossible
  .L228:
  .L226:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_finishState
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_finishState:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L229:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_cleanStateOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L230
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  jmp .L231
  .L230:
  cmp qword ptr [rbp-72], 0
  jne .L232
  .L230x:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPackageOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msSourceOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msIfaceHashOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_depHashesOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImportsOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msImplicitImportsOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msExportsOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msFixitiesOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msMacrosOf
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPreparedOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msDefLocsOf
  mov qword ptr [rbp-192], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  jmp .L233
  .L232:
  call rt_trap_impossible
  .L233:
  .L231:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates_lam238
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates_lam238:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_finishState
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_setPrepared
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates_lam237
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates_lam237:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates_lam238]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L234:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L235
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
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedForModule
  mov qword ptr [rbp-96], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates_lam237]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L235:
  cmp qword ptr [rbp-48], 0
  jne .L239
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam242
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam242:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_mkStateBase
  add rsp, 16
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam243
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam243:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msIfaceHashOf
  mov qword ptr [rbp-64], rax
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
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam244
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam244:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L241:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_argRigsOfProgram
  mov qword ptr [rbp-80], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam242]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam243_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  mov rdx, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_preparedStates
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo_lam244]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ownerOfAny
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ownerOfAny:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L245:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_defOwnerOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L246
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L247
  .L246:
  cmp qword ptr [rbp-40], 0
  jne .L248
  .L246x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataOwnerOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L250
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L251
  .L250:
  cmp qword ptr [rbp-80], 0
  jne .L252
  .L250x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorOwnerOf
  .L252:
  call rt_trap_impossible
  .L253:
  .L251:
  jmp .L249
  .L248:
  call rt_trap_impossible
  .L249:
  .L247:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageIssueOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageIssueOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L254:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-56]
  mov rcx, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L255
  lea rax, [rip + .Llit_4]
  jmp .L256
  .L255:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-56]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L257
  lea rax, [rip + .Llit_4]
  jmp .L258
  .L257:
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ownerOfAny
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L259
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call rt_str_eq
  test rax, rax
  je .L261
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Core_x46_not
  jmp .L262
  .L261:
  mov rax, 0
  .L262:
  test rax, rax
  je .L263
  .L262x:
  lea rax, [rip + .Llit_4]
  jmp .L264
  .L263:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-80]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L265
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-56]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L267
  lea rax, [rip + .Llit_4]
  jmp .L268
  .L267:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-56]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-80]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  .L268:
  jmp .L266
  .L265:
  lea rax, [rip + .Llit_4]
  .L266:
  .L264:
  jmp .L260
  .L259:
  cmp qword ptr [rbp-72], 0
  jne .L269
  .L259x:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L269:
  call rt_trap_impossible
  .L270:
  .L260:
  .L258:
  .L256:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageIssueGo
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageIssueGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L271:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L272
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageIssueOf
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L274
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L271
  .L274:
  mov rax, [rbp-96]
  .L275:
  jmp .L273
  .L272:
  cmp qword ptr [rbp-72], 0
  jne .L276
  .L272x:
  lea rax, [rip + .Llit_4]
  jmp .L277
  .L276:
  call rt_trap_impossible
  .L277:
  .L273:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_isSealName
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_isSealName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L278:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_artifactNamesOf_lam280
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_artifactNamesOf_lam280:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_isSealName
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_artifactNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_artifactNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L279:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_artifactNamesOf_lam280_1]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDefs
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgInsts
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName_1]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgClasses
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGlobals
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L281:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorNamesOf_lam283
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorNamesOf_lam283:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L282:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorNamesOf_lam283_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L284:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_dataNamesOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ctorNamesOf
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedInsts
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName_1]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedClasses
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_cachedGlobals
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateNamesOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateNamesOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateNamesOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateArtifactNames
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateArtifactNames:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L285:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateNamesOf_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_firstCoverageIssue
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_firstCoverageIssue:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L286:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateArtifactNames
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statePreludeNames]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_artifactNamesOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageIssueGo
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L287
  lea rax, [rip + rt_zero_ctor]
  jmp .L288
  .L287:
  mov rax, [rbp-144]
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
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageResult
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageResult:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L289:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_firstCoverageIssue
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L290
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L290:
  cmp qword ptr [rbp-64], 0
  jne .L292
  .L290x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L293
  .L292:
  call rt_trap_impossible
  .L293:
  .L291:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage_lam295
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage_lam295:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulePackageOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage_lam298
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage_lam298:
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
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_coverageResult
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage:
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
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L294:
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage_lam295]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleTopoOrder
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_unitOwnersOfModuleWith_2]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L296
  mov rsi, [rbp-136]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L297
  .L296:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L297:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_splitMetaOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_ownerIndexOf
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_progPartsOf
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf_1]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-280]
  push rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov rdx, [rbp-248]
  mov rcx, [rbp-256]
  mov r8, [rbp-264]
  mov r9, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_statesGo
  add rsp, 16
  mov qword ptr [rbp-296], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_stateOfPackage_lam298]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleNamesOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L299:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L300
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_moduleNamesOf
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L301
  .L300:
  cmp qword ptr [rbp-32], 0
  jne .L302
  .L300x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L301:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encSourceInfo
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encSourceInfo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L304:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encInt
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam309
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam309:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam308
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam308:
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
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam309]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam307
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam307:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam308]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam306
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam306:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam307]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L305:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo_lam306]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_thenPair
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDepPair
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDepPair:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L310:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_lam313
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_lam313:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_lam312
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_lam312:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_lam313]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_thenPair
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L311:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_lam312]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_thenPair
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDepPair
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDepPair:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDepPair
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleStatePayload
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleStatePayload:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L314:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encDepPair_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport_2]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encImport_2]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encExportEntry_2]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encFixity_2]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encMacroDecl_2]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_encRecordMeta_2]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_encDecl_2]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_encDefLoc_2]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-320]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_encCachedProgram
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-280]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-256]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-232]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-208]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-184]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encList
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encSourceInfo
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encStr
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleStatePayload
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleStatePayload:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleStatePayload
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleState
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleState:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L315:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_encModuleStatePayload_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_encTop
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam330
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam330:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rsi
  mov rax, [rip + rt_caf_Applicative_2b2b444bd70c3f37_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-240], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_pure
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam329
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam329:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_decDefLoc_2]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-160], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam330]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam328
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam328:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Cache_x46_decCachedProgram
  mov qword ptr [rbp-144], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam329]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+112], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam327
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam327:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decDecl_2]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-144], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam328]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-144]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam326
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam326:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_decRecordMeta_2]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-136], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam327]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-136]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam325
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam325:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decMacroDecl_2]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-128], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam326]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-128]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam324
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam324:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decFixity_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-120], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam325]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-120]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam323
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam323:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Canonical_x46_decExportEntry_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-112], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam324]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam322
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam322:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-104], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam323]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam321
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam321:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Canonical_x46_Ast_x46_decImport_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-96], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam322]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam320
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam320:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decDepPair_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decList
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam321]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-88]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam319
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam319:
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
  mov qword ptr [rbp-40], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam320]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam318
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam318:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decSourceInfo
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam319]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam317
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam317:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam318]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L316:
  mov rax, [rip + rt_caf_Monad_18bce8eb51c93fdf_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload_lam317]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x62__x62__x61_
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStateComplete
vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStateComplete:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L331:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_curOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_decModuleStatePayload
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L332
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Encoding_x46_curAtEnd
  test rax, rax
  je .L334
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L335
  .L334:
  lea rax, [rip + rt_zero_ctor]
  .L335:
  jmp .L333
  .L332:
  cmp qword ptr [rbp-56], 0
  jne .L336
  .L332x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L337
  .L336:
  call rt_trap_impossible
  .L337:
  .L333:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msCachedOf
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msRecordsOf
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPreparedOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPreparedOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msPreparedOf
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_Iface_x46_msNameOf
.section .note.GNU-stack,"",@progbits
