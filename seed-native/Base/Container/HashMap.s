.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 34
  .ascii "Base.Container.HashMap._bucketPut\000"
.Llit_1:
  .quad 37
  .ascii "Base.Container.HashMap._bucketRemove\000"
.Llit_2:
  .quad 37
  .ascii "Base.Container.HashMap._bucketLookup\000"
.Llit_3:
  .quad 37
  .ascii "Base.Container.HashMap._insertBottom\000"
.Llit_4:
  .quad 33
  .ascii "Base.Container.HashMap._insertAt\000"
.Llit_5:
  .quad 35
  .ascii "Base.Container.HashMap._trieInsert\000"
.Llit_6:
  .quad 39
  .ascii "Base.Container.HashMap._trieFromListGo\000"
.Llit_7:
  .quad 30
  .ascii "Base.Container.HashMap.insert\000"
.Llit_8:
  .quad 33
  .ascii "Base.Container.HashMap._lookupAt\000"
.Llit_9:
  .quad 30
  .ascii "Base.Container.HashMap.lookup\000"
.Llit_10:
  .quad 30
  .ascii "Base.Container.HashMap.member\000"
.Llit_11:
  .quad 37
  .ascii "Base.Container.HashMap._collapseKids\000"
.Llit_12:
  .quad 37
  .ascii "Base.Container.HashMap._removeBottom\000"
.Llit_13:
  .quad 33
  .ascii "Base.Container.HashMap._removeAt\000"
.Llit_14:
  .quad 33
  .ascii "Base.Container.HashMap.insertAll\000"
.Llit_15:
  .quad 35
  .ascii "Base.Container.HashMap._toListFuel\000"
.Llit_16:
  .quad 30
  .ascii "Base.Container.HashMap.remove\000"
.Llit_17:
  .quad 30
  .ascii "Base.Container.HashMap.toList\000"
.Llit_18:
  .quad 28
  .ascii "Base.Container.HashMap.size\000"
.Llit_19:
  .quad 39
  .ascii "Base.Container.HashMap.insertAll$s9466\000"
.Llit_20:
  .quad 38
  .ascii "Base.Container.HashMap.fromList$s9468\000"
.Llit_21:
  .quad 36
  .ascii "Base.Container.HashMap.lookup$s9469\000"
.Llit_22:
  .quad 38
  .ascii "Base.Container.HashMap.fromList$s9470\000"
.Llit_23:
  .quad 36
  .ascii "Base.Container.HashMap.insert$s9471\000"
.Llit_24:
  .quad 36
  .ascii "Base.Container.HashMap.lookup$s9488\000"
.section .text
.globl vuna_Base_x46_Container_x46_HashMap_x46__smallLimit
vuna_Base_x46_Container_x46_HashMap_x46__smallLimit:
  mov rax, 16
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__smallShrink
vuna_Base_x46_Container_x46_HashMap_x46__smallShrink:
  mov rax, 8
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__fullBitmap
vuna_Base_x46_Container_x46_HashMap_x46__fullBitmap:
  mov rax, 4294967295
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__fragOf
vuna_Base_x46_Container_x46_HashMap_x46__fragOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_bit_shr
  mov qword ptr [rbp-32], rax
  mov rax, 31
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.globl vuna_Base_x46_Container_x46_HashMap_x46__bitOf
vuna_Base_x46_Container_x46_HashMap_x46__bitOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rdi, 1
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_bit_shl
.globl vuna_Base_x46_Container_x46_HashMap_x46__twoBranch
vuna_Base_x46_Container_x46_HashMap_x46__twoBranch:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L2:
  mov rdi, 1
  mov rsi, [rbp-16]
  call rt_bit_shl
  mov qword ptr [rbp-48], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call rt_bit_shl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  cmp rax, [rbp-32]
  jge .L3
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_arrayFromList
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L4
  .L3:
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call rt_arrayFromList
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L4:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__bucketPut
vuna_Base_x46_Container_x46_HashMap_x46__bucketPut:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L5:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L6
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L8
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L10
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r11, [rdi]
  call r11
  jmp .L11
  .L10:
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L11:
  jmp .L9
  .L8:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-112]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L9:
  test rax, rax
  je .L12
  .L9x:
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L13
  .L12:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketPut
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L13:
  jmp .L7
  .L6:
  test rbx, rbx
  jne .L14
  .L6x:
  mov rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L15
  .L14:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L15:
  .L7:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__bucketRemove
vuna_Base_x46_Container_x46_HashMap_x46__bucketRemove:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L16:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L17
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L19
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L21
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r11, [rdi]
  call r11
  jmp .L22
  .L21:
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L22:
  jmp .L20
  .L19:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L20:
  test rax, rax
  je .L23
  .L20x:
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L24
  .L23:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketRemove
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L24:
  jmp .L18
  .L17:
  test rbx, rbx
  jne .L25
  .L17x:
  mov rax, 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L26
  .L25:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L26:
  .L18:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L27:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L28
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L30
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L32
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L33
  .L32:
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L33:
  jmp .L31
  .L30:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L31:
  test rax, rax
  je .L34
  .L31x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L35
  .L34:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L27
  .L35:
  jmp .L29
  .L28:
  cmp qword ptr [rbp-48], 0
  jne .L36
  .L28x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L37
  .L36:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L37:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__merge
vuna_Base_x46_Container_x46_HashMap_x46__merge:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r15, rsi
  mov qword ptr [rbp-32], rdx
  mov r14, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rbx, [rbp+64]
  mov rax, [rbp+72]
  mov qword ptr [rbp-72], rax
  .L38:
  mov rdi, r14
  mov rsi, r15
  call rt_bit_shr
  mov qword ptr [rbp-80], rax
  mov rax, 31
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_bit_and
  mov r12, rax
  mov rdi, rbx
  mov rsi, r15
  call rt_bit_shr
  mov qword ptr [rbp-104], rax
  mov rax, 31
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-120], rax
  cmp r12, [rbp-120]
  jne .L39
  mov rax, [rbp-32]
  cmp rax, 1
  jg .L41
  mov qword ptr [rbp-128], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L42
  .L41:
  mov rdi, 1
  mov rsi, r12
  call rt_bit_shl
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rax, r15
  add rax, 5
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov r11, r14
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  mov r10, rbx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  push rax
  push r10
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, r11
  mov r8, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r9, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__merge
  add rsp, 16
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  call rt_arrayFromList
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L42:
  jmp .L40
  .L39:
  mov qword ptr [rbp-320], r12
  mov qword ptr [rbp-328], r14
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r14
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-408], rax
  mov qword ptr [rbp-416], rbx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, r12
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__twoBranch
  .L40:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__insertBottom
vuna_Base_x46_Container_x46_HashMap_x46__insertBottom:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L43:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L44
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 1
  jne .L46
  .L44x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketPut
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 2
  jne .L48
  .L46x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L49
  .L48:
  cmp rbx, 3
  jne .L50
  .L48x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L51
  .L50:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L51:
  .L49:
  .L47:
  .L45:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__insertAt
vuna_Base_x46_Container_x46_HashMap_x46__insertAt:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1200
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r14, rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  .L52:
  mov rdi, rbx
  mov rsi, [rbp-24]
  call rt_bit_shr
  mov qword ptr [rbp-72], rax
  mov rax, 31
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 3
  jne .L53
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov r11, [rbp-120]
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L55
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L56
  .L55:
  cmp r14, 1
  jg .L57
  .L55x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rcx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__insertBottom
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-232]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call rt_array_set
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L58
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  add rax, 5
  mov qword ptr [rbp-288], rax
  mov rax, r14
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-328], rax
  sub rsp, 8
  mov qword ptr [rbp-328], 0
  push rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  mov rcx, r11
  mov r8, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r9, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__insertAt
  add rsp, 16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  call rt_array_set
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L58:
  .L56:
  jmp .L54
  .L53:
  cmp r13, 2
  jne .L59
  .L53x:
  mov rdx, [rbp-96]
  mov r12, [rdx+8]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdi, 1
  mov rsi, [rbp-88]
  call rt_bit_shl
  mov qword ptr [rbp-440], rax
  mov rax, r12
  mov r11, [rbp-440]
  sub r11, 1
  and rax, r11
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_popcount32
  mov qword ptr [rbp-456], rax
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov r15, rax
  mov rax, r12
  mov r11, [rbp-440]
  and rax, r11
  jne .L61
  mov rax, r12
  or rax, r11
  mov qword ptr [rbp-472], rax
  mov rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov qword ptr [rbp-496], rax
  mov qword ptr [rbp-504], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov rdx, rax
  mov qword ptr [rbp-576], 0
  call rt_array_insert_at
  mov qword ptr [rbp-584], rax
  mov r11, [rbp-472]
  mov r10, [rip + rt_caf_Base_x46_Container_x46_HashMap_x46__fullBitmap]
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L63
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L64
  .L63:
  mov rax, [rbp-472]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L64:
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L62
  .L61:
  cmp r14, 1
  jg .L65
  .L61x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-648], rax
  mov qword ptr [rbp-656], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-432]
  mov r11, r15
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rbx
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rcx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov r8, rax
  mov qword ptr [rbp-680], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__insertBottom
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-712], rax
  mov qword ptr [rbp-720], r12
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-728], rax
  mov r11, r15
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-744], 0
  call rt_array_set
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], r12
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L66
  .L65:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  add rax, 5
  mov qword ptr [rbp-792], rax
  mov rax, r14
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-808], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-432]
  mov r11, r15
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-832], rax
  sub rsp, 8
  mov qword ptr [rbp-832], 0
  push rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, [rbp-792]
  mov rdx, [rbp-800]
  mov rcx, rbx
  mov r8, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov r9, [rbp-824]
  mov qword ptr [rbp-824], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__insertAt
  add rsp, 16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-848], rax
  mov qword ptr [rbp-840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-864], rax
  mov qword ptr [rbp-872], r12
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-880], rax
  mov r11, r15
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-896], 0
  call rt_array_set
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], r12
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L66:
  .L62:
  jmp .L60
  .L59:
  cmp r13, 1
  jne .L67
  .L59x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-944], rax
  cmp rbx, [rbp-936]
  jne .L69
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rcx, rax
  mov qword ptr [rbp-944], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketPut
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-976], rax
  mov qword ptr [rbp-984], rbx
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  jmp .L70
  .L69:
  mov rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov r11, r14
  mov r10, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  push rax
  mov rax, [rbp-1080]
  push rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, [rbp-1040]
  mov rdx, r11
  mov rcx, r10
  mov r8, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov r9, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__merge
  add rsp, 16
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L70:
  jmp .L68
  .L67:
  test r13, r13
  jne .L71
  .L67x:
  mov rax, 1
  mov qword ptr [rbp-1112], rax
  mov qword ptr [rbp-1120], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L72
  .L71:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L72:
  .L68:
  .L60:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__trieInsert
vuna_Base_x46_Container_x46_HashMap_x46__trieInsert:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L73:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 13
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L74
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L76
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L77
  .L76:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L77:
  jmp .L75
  .L74:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-96]
  mov rdx, [rbp-88]
  call rt_trap_case
  .L75:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov r9, [rbp-144]
  call vuna_Base_x46_Container_x46_HashMap_x46__insertAt
  add rsp, 16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  test rax, rax
  je .L78
  mov rax, [rbp-56]
  add rax, 1
  jmp .L79
  .L78:
  mov rax, [rbp-56]
  .L79:
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__trieFromListGo
vuna_Base_x46_Container_x46_HashMap_x46__trieFromListGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  .L80:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L81
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov r8, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r9, rbx
  call vuna_Base_x46_Container_x46_HashMap_x46__trieInsert
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-128]
  mov rbx, rax
  jmp .L80
  .L81:
  cmp qword ptr [rbp-64], 0
  jne .L83
  .L81x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rbx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L84
  .L83:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L84:
  .L82:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__trieFromList
vuna_Base_x46_Container_x46_HashMap_x46__trieFromList:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46__trieFromListGo
.globl vuna_Base_x46_Container_x46_HashMap_x46_insert
vuna_Base_x46_Container_x46_HashMap_x46_insert:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L86:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L87
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 13
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L89
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L91
  mov rsi, [rbp-144]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L92
  .L91:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L92:
  jmp .L90
  .L89:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, [rbp-120]
  mov rdx, [rbp-112]
  call rt_trap_case
  .L90:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-152]
  mov r8, [rbp-160]
  mov r9, [rbp-168]
  call vuna_Base_x46_Container_x46_HashMap_x46__insertAt
  add rsp, 16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  test rax, rax
  je .L93
  mov rax, [rbp-80]
  add rax, 1
  jmp .L94
  .L93:
  mov rax, [rbp-80]
  .L94:
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L88
  .L87:
  test r12, r12
  jne .L95
  .L87x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rbx, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketPut
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  test rax, rax
  je .L97
  mov r11, rbx
  mov r10, [rip + rt_caf_Base_x46_Container_x46_HashMap_x46__smallLimit]
  xor rax, rax
  cmp r11, r10
  setl al
  test rax, rax
  je .L99
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L100
  .L99:
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov rdx, [rbp-320]
  mov rcx, [rbp-328]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__trieFromListGo
  .L100:
  jmp .L98
  .L97:
  mov rax, [rbp-272]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-352], rbx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, rdx
  .L98:
  jmp .L96
  .L95:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-56]
  call rt_trap_case
  .L96:
  .L88:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__lookupAt
vuna_Base_x46_Container_x46_HashMap_x46__lookupAt:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov r12, rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L101:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L102
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, r13
  call rt_bit_shr
  mov qword ptr [rbp-96], rax
  mov rax, 31
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_array_get
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L104
  lea rax, [rip + rt_zero_ctor]
  jmp .L105
  .L104:
  cmp r12, 1
  jg .L106
  .L104x:
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L108
  lea rax, [rip + rt_zero_ctor]
  jmp .L109
  .L108:
  cmp qword ptr [rbp-168], 1
  jne .L110
  .L108x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
  .L110:
  cmp qword ptr [rbp-168], 2
  jne .L112
  .L110x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L113
  .L112:
  cmp qword ptr [rbp-168], 3
  jne .L114
  .L112x:
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L115
  .L114:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-168]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_trap_case
  .L115:
  .L113:
  .L111:
  .L109:
  jmp .L107
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add r13, 5
  sub r12, 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-56], rax
  jmp .L101
  .L107:
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-72], 2
  jne .L116
  .L102x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, 1
  mov qword ptr [rbp-232], rax
  mov rdi, rbx
  mov rsi, r13
  call rt_bit_shr
  mov qword ptr [rbp-240], rax
  mov rax, 31
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_bit_shl
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-216]
  mov r11, [rbp-264]
  and rax, r11
  jne .L118
  lea rax, [rip + rt_zero_ctor]
  jmp .L119
  .L118:
  mov rax, [rbp-216]
  mov r11, [rbp-264]
  sub r11, 1
  and rax, r11
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_popcount32
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r11, [rbp-288]
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-296], rax
  cmp r12, 1
  jg .L120
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L122
  lea rax, [rip + rt_zero_ctor]
  jmp .L123
  .L122:
  cmp qword ptr [rbp-312], 1
  jne .L124
  .L122x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
  .L124:
  cmp qword ptr [rbp-312], 2
  jne .L126
  .L124x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L127
  .L126:
  cmp qword ptr [rbp-312], 3
  jne .L128
  .L126x:
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L129
  .L128:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-312]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  call rt_trap_case
  .L129:
  .L127:
  .L125:
  .L123:
  jmp .L121
  .L120:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add r13, 5
  sub r12, 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-56], rax
  jmp .L101
  .L121:
  .L119:
  jmp .L117
  .L116:
  cmp qword ptr [rbp-72], 1
  jne .L130
  .L116x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
  .L130:
  cmp qword ptr [rbp-72], 0
  jne .L132
  .L130x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L133
  .L132:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L133:
  .L131:
  .L117:
  .L103:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_lookup
vuna_Base_x46_Container_x46_HashMap_x46_lookup:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L134:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L135
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 13
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L137
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L139
  mov rsi, [rbp-136]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L140
  .L139:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L140:
  jmp .L138
  .L137:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, [rbp-112]
  mov rdx, [rbp-104]
  call rt_trap_case
  .L138:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-144]
  mov r8, [rbp-152]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__lookupAt
  .L135:
  test rbx, rbx
  jne .L141
  .L135x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
  .L141:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L142:
  .L136:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_member
vuna_Base_x46_Container_x46_HashMap_x46_member:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L143:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L144
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L145
  .L144:
  test rbx, rbx
  jne .L146
  .L144x:
  mov rax, 0
  jmp .L147
  .L146:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L147:
  .L145:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__collapseKids
vuna_Base_x46_Container_x46_HashMap_x46__collapseKids:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L148:
  mov rdi, [rbp-24]
  call rt_array_length
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L149
  mov rax, [rbp-24]
  mov r11, 0
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L151
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov r11, 0
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  jmp .L152
  .L151:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L152:
  jmp .L150
  .L149:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__removeBottom
vuna_Base_x46_Container_x46_HashMap_x46__removeBottom:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L153:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L154
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L155
  .L154:
  cmp rbx, 1
  jne .L156
  .L154x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketRemove
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  test rax, rax
  je .L158
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L160
  mov rax, 1
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L161
  .L160:
  mov rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L161:
  jmp .L159
  .L158:
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L159:
  jmp .L157
  .L156:
  cmp rbx, 2
  jne .L162
  .L156x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L163
  .L162:
  cmp rbx, 3
  jne .L164
  .L162x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L165
  .L164:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L165:
  .L163:
  .L157:
  .L155:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__removeAt
vuna_Base_x46_Container_x46_HashMap_x46__removeAt:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1808
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L166:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L167
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call rt_bit_shr
  mov qword ptr [rbp-88], rax
  mov rax, 31
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov r11, [rbp-112]
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L169
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L170
  .L169:
  mov rax, [rbp-32]
  cmp rax, 1
  jg .L171
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__removeBottom
  jmp .L172
  .L171:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  add rax, 5
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov r8, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r9, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__removeAt
  .L172:
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  test rax, rax
  je .L173
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L175
  mov rax, [rip + rt_caf_Base_x46_Container_x46_HashMap_x46__fullBitmap]
  mov qword ptr [rbp-264], rax
  mov rax, 1
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call rt_bit_shr
  mov qword ptr [rbp-280], rax
  mov rax, 31
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_bit_shl
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-312], rax
  mov rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-112]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  call rt_array_remove_at
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L176
  .L175:
  cmp qword ptr [rbp-256], 1
  jne .L177
  .L175x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, [rbp-416]
  mov rdx, rax
  mov qword ptr [rbp-424], 0
  call rt_array_set
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L178
  .L177:
  cmp qword ptr [rbp-256], 2
  jne .L179
  .L177x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov rdx, rax
  mov qword ptr [rbp-504], 0
  call rt_array_set
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L180
  .L179:
  cmp qword ptr [rbp-256], 3
  jne .L181
  .L179x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov rdx, rax
  mov qword ptr [rbp-576], 0
  call rt_array_set
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L182
  .L181:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-256]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call rt_trap_case
  .L182:
  .L180:
  .L178:
  .L176:
  jmp .L174
  .L173:
  mov rax, 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L174:
  .L170:
  jmp .L168
  .L167:
  cmp qword ptr [rbp-72], 2
  jne .L183
  .L167x:
  mov rdx, [rbp-64]
  mov rbx, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46__fragOf
  mov qword ptr [rbp-656], rax
  mov rdi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__bitOf
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  mov r11, [rbp-664]
  and rax, r11
  jne .L185
  mov rax, 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  jmp .L186
  .L185:
  mov rax, rbx
  mov r11, [rbp-664]
  sub r11, 1
  and rax, r11
  mov qword ptr [rbp-696], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_popcount32
  mov qword ptr [rbp-704], rax
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov r12, rax
  mov rax, [rbp-648]
  mov r11, r12
  test r11, r11
  jl rt_trap_array_oob_codegen
  cmp r11, [rax]
  jge rt_trap_array_oob_codegen
  lea rax, [rax+8]
  mov rax, [rax+r11*8]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-32]
  cmp rax, 1
  jg .L187
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__removeBottom
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  mov qword ptr [rbp-736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-744]
  test rax, rax
  je .L189
  mov rax, [rbp-752]
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov r15, [rdx]
  test r15, r15
  jne .L191
  mov rax, rbx
  mov r11, [rbp-664]
  mov qword ptr [rbp-664], 0
  xor rax, r11
  mov qword ptr [rbp-776], rax
  test rax, rax
  jne .L193
  mov rax, 1
  mov qword ptr [rbp-784], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L194
  .L193:
  mov rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, rax
  call rt_array_remove_at
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__collapseKids
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-856]
  mov qword ptr [rdx], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L194:
  jmp .L192
  .L191:
  cmp r15, 1
  jne .L195
  .L191x:
  mov rdx, [rbp-760]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-880], rax
  mov qword ptr [rbp-888], rbx
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-896], rax
  mov r11, r12
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-912], 0
  call rt_array_set
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  jmp .L196
  .L195:
  cmp r15, 2
  jne .L197
  .L195x:
  mov rdx, [rbp-760]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-968], rax
  mov qword ptr [rbp-976], rbx
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-984], rax
  mov r11, r12
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-1000], 0
  call rt_array_set
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L198
  .L197:
  cmp r15, 3
  jne .L199
  .L197x:
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rax, [rdx+8]
  mov rax, 1
  mov qword ptr [rbp-1048], rax
  mov qword ptr [rbp-1056], rbx
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1064], rax
  mov r11, r12
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-1080], 0
  call rt_array_set
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  jmp .L200
  .L199:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  call rt_trap_case
  .L200:
  .L198:
  .L196:
  .L192:
  jmp .L190
  .L189:
  mov rax, 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L190:
  jmp .L188
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-24]
  add rax, 5
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rsi, [rbp-1152]
  mov rdx, [rbp-1160]
  mov rcx, [rbp-1168]
  mov r8, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov r9, rax
  mov qword ptr [rbp-1184], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__removeAt
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1208], rax
  mov qword ptr [rbp-1200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1208]
  test rax, rax
  je .L201
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov r14, [rdx]
  test r14, r14
  jne .L203
  mov rax, rbx
  mov r11, [rbp-664]
  mov qword ptr [rbp-664], 0
  xor rax, r11
  mov qword ptr [rbp-1240], rax
  test rax, rax
  jne .L205
  mov rax, 1
  mov qword ptr [rbp-1248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1248]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L206
  .L205:
  mov rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rsi, rax
  call rt_array_remove_at
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rsi, rax
  mov qword ptr [rbp-1304], 0
  call vuna_Base_x46_Container_x46_HashMap_x46__collapseKids
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L206:
  jmp .L204
  .L203:
  cmp r14, 1
  jne .L207
  .L203x:
  mov rdx, [rbp-1224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-1344], rax
  mov qword ptr [rbp-1352], rbx
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1360], rax
  mov r11, r12
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  call rt_array_set
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  jmp .L208
  .L207:
  cmp r14, 2
  jne .L209
  .L207x:
  mov rdx, [rbp-1224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx+16]
  mov rax, 1
  mov qword ptr [rbp-1432], rax
  mov qword ptr [rbp-1440], rbx
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1448], rax
  mov r11, r12
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-1464], 0
  call rt_array_set
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L210
  .L209:
  cmp r14, 3
  jne .L211
  .L209x:
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rax, [rdx+8]
  mov rax, 1
  mov qword ptr [rbp-1512], rax
  mov qword ptr [rbp-1520], rbx
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-1528], rax
  mov r11, r12
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-1544], 0
  call rt_array_set
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-1512]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1576], 0
  jmp .L212
  .L211:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  call rt_trap_case
  .L212:
  .L210:
  .L208:
  .L204:
  jmp .L202
  .L201:
  mov rax, 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L202:
  .L188:
  .L186:
  jmp .L184
  .L183:
  cmp qword ptr [rbp-72], 1
  jne .L213
  .L183x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketRemove
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1640], rax
  mov qword ptr [rbp-1632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1640]
  test rax, rax
  je .L215
  mov rdx, [rbp-1648]
  mov rax, [rdx]
  mov qword ptr [rbp-1664], rax
  cmp qword ptr [rbp-1664], 0
  jne .L217
  mov rax, 1
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1672]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  jmp .L218
  .L217:
  mov rax, 1
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L218:
  jmp .L216
  .L215:
  mov rax, 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1760], rax
  call rt_alloc32
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1744]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L216:
  jmp .L214
  .L213:
  cmp qword ptr [rbp-72], 0
  jne .L219
  .L213x:
  mov rax, 0
  mov qword ptr [rbp-1792], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1808], 0
  jmp .L220
  .L219:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L220:
  .L214:
  .L184:
  .L168:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_insertAll
vuna_Base_x46_Container_x46_HashMap_x46_insertAll:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L221:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L222
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L221
  .L222:
  cmp qword ptr [rbp-56], 0
  jne .L224
  .L222x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L225
  .L224:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L225:
  .L223:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_ofNames
vuna_Base_x46_Container_x46_HashMap_x46_ofNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L226:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9467
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9468
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9466
.globl vuna_Base_x46_Container_x46_HashMap_x46__toListFuel_lam232
vuna_Base_x46_Container_x46_HashMap_x46__toListFuel_lam232:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46__toListFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__toListFuel_lam237
vuna_Base_x46_Container_x46_HashMap_x46__toListFuel_lam237:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46__toListFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46__toListFuel
vuna_Base_x46_Container_x46_HashMap_x46__toListFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L227:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L228
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test r12, r12
  jg .L230
  lea rax, [rip + rt_zero_ctor]
  jmp .L231
  .L230:
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Base_x46_Container_x46_HashMap_x46__toListFuel_lam232]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_arrayToList
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L231:
  jmp .L229
  .L228:
  cmp rbx, 3
  jne .L233
  .L228x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  test r12, r12
  jg .L235
  lea rax, [rip + rt_zero_ctor]
  jmp .L236
  .L235:
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Base_x46_Container_x46_HashMap_x46__toListFuel_lam237]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_arrayToList
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L236:
  jmp .L234
  .L233:
  cmp rbx, 1
  jne .L238
  .L233x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  jmp .L239
  .L238:
  test rbx, rbx
  jne .L240
  .L238x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L241
  .L240:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L241:
  .L239:
  .L234:
  .L229:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_remove
vuna_Base_x46_Container_x46_HashMap_x46_remove:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L242:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L243
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov r13, rax
  test rax, rax
  jg .L245
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], r13
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], r13
  mov rax, rdx
  jmp .L246
  .L245:
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 13
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L247
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L249
  mov rsi, [rbp-160]
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  jmp .L250
  .L249:
  sub rsp, 8
  mov rax, [rbp-160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-152]
  call rt_apply
  add rsp, 16
  .L250:
  jmp .L248
  .L247:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, [rbp-136]
  mov rdx, [rbp-128]
  call rt_trap_case
  .L248:
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov r9, rax
  call vuna_Base_x46_Container_x46_HashMap_x46__removeAt
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  test rax, rax
  je .L251
  mov rax, r13
  sub rax, 1
  mov rbx, rax
  mov r11, rbx
  mov r10, [rip + rt_caf_Base_x46_Container_x46_HashMap_x46__smallShrink]
  xor rax, rax
  cmp r11, r10
  setle al
  test rax, rax
  je .L253
  mov rdi, 13
  mov rsi, [rbp-216]
  call vuna_Base_x46_Container_x46_HashMap_x46__toListFuel
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rbx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, rdx
  jmp .L254
  .L253:
  mov rax, [rbp-216]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], rbx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, rdx
  .L254:
  jmp .L252
  .L251:
  mov rax, [rbp-64]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-288], r13
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], r13
  mov rax, rdx
  .L252:
  .L246:
  jmp .L244
  .L243:
  test r14, r14
  jne .L255
  .L243x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-304]
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketRemove
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-336]
  test rax, rax
  je .L257
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-312]
  sub rax, 1
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L258
  .L257:
  mov rax, [rbp-304]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L258:
  jmp .L256
  .L255:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-48]
  call rt_trap_case
  .L256:
  .L244:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_toList
vuna_Base_x46_Container_x46_HashMap_x46_toList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L260
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rdi, 13
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__toListFuel
  .L260:
  test rbx, rbx
  jne .L262
  .L260x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  jmp .L263
  .L262:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L263:
  .L261:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_size
vuna_Base_x46_Container_x46_HashMap_x46_size:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L264:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L265
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L266
  .L265:
  test rbx, rbx
  jne .L267
  .L265x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L268
  .L267:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L268:
  .L266:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9466
vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9466:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L269:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L270
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-16], rax
  jmp .L269
  .L270:
  cmp qword ptr [rbp-48], 0
  jne .L272
  .L270x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L273
  .L272:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L273:
  .L271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9468
vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9468:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L274:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L275
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9468
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L275:
  test rbx, rbx
  jne .L277
  .L275x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L278
  .L277:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L278:
  .L276:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9469
vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9469:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L279:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L280
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 13
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Class_x46_Hashable_x46_hash
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__lookupAt
  .L280:
  test rbx, rbx
  jne .L282
  .L280x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
  .L282:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L283:
  .L281:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9470
vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9470:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L284:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L285
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9470
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9471
  .L285:
  test rbx, rbx
  jne .L287
  .L285x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L288
  .L287:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L288:
  .L286:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9471
vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9471:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L289:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L290
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 13
  mov qword ptr [rbp-96], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Class_x46_Hashable_x46_hash
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Base_x46_Container_x46_HashMap_x46__insertAt
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  test rax, rax
  je .L292
  mov rax, [rbp-72]
  add rax, 1
  jmp .L293
  .L292:
  mov rax, [rbp-72]
  .L293:
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L291
  .L290:
  test r12, r12
  jne .L294
  .L290x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rbx, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46__bucketPut
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  test rax, rax
  je .L296
  mov r11, rbx
  mov r10, [rip + rt_caf_Base_x46_Container_x46_HashMap_x46__smallLimit]
  xor rax, rax
  cmp r11, r10
  setl al
  test rax, rax
  je .L298
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L299
  .L298:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rbp-16]
  mov rdx, [rbp-224]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__trieFromList
  .L299:
  jmp .L297
  .L296:
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], rbx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, rdx
  .L297:
  jmp .L295
  .L294:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L295:
  .L291:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9488
vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9488:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L300:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L301
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 13
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Class_x46_Hashable_x46_hash
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__lookupAt
  .L301:
  test rbx, rbx
  jne .L303
  .L301x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46__bucketLookup
  .L303:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L304:
  .L302:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
