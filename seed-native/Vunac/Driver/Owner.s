.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 4
  .ascii "Main"
.Llit_2:
  .quad 34
  .ascii "Vunac.Driver.Owner.splitDeclNames\000"
.Llit_3:
  .quad 34
  .ascii "Vunac.Driver.Owner.splitDataNames\000"
.Llit_4:
  .quad 33
  .ascii "Vunac.Driver.Owner.headClassName\000"
.Llit_5:
  .quad 42
  .ascii "Vunac.Driver.Owner.hasFieldRecordTypeExpr\000"
.Llit_6:
  .quad 39
  .ascii "Vunac.Driver.Owner.splitHasFieldOwners\000"
.Llit_7:
  .quad 38
  .ascii "Vunac.Driver.Owner.splitDerivedOwners\000"
.Llit_8:
  .quad 40
  .ascii "Vunac.Driver.Owner.splitInstanceOwnerOf\000"
.Llit_9:
  .quad 40
  .ascii "Vunac.Driver.Owner.splitClassDefOwnerOf\000"
.Llit_10:
  .quad 41
  .ascii "Vunac.Driver.Owner.splitClassDataOwnerOf\000"
.Llit_11:
  .quad 5
  .ascii "Dict_"
.Llit_12:
  .quad 41
  .ascii "Vunac.Driver.Owner.splitInstanceOwnersGo\000"
.Llit_13:
  .quad 38
  .ascii "Vunac.Driver.Owner.terminationContext\000"
.Llit_14:
  .quad 33
  .ascii "Vunac.Driver.Owner.unitOwnerName\000"
.Llit_15:
  .quad 33
  .ascii "Vunac.Driver.Owner.unitOwnerDefs\000"
.Llit_16:
  .quad 34
  .ascii "Vunac.Driver.Owner.unitOwnerDatas\000"
.section .text
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan
vuna_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_entryOwner
vuna_Vunac_x46_Driver_x46_Owner_x46_entryOwner:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_modulePrefixOfName
vuna_Vunac_x46_Driver_x46_Owner_x46_modulePrefixOfName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfName
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 2
  jne .L4
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L5
  .L4:
  cmp qword ptr [rbp-64], 3
  jne .L6
  .L4x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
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
  jmp .L7
  .L6:
  cmp qword ptr [rbp-64], 0
  jne .L8
  .L6x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+88]
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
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
  jmp .L9
  .L8:
  cmp qword ptr [rbp-64], 4
  jne .L10
  .L8x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+64]
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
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
  jmp .L11
  .L10:
  cmp qword ptr [rbp-64], 5
  jne .L12
  .L10x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  jmp .L13
  .L12:
  cmp qword ptr [rbp-64], 1
  jne .L14
  .L12x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1
  .L14:
  cmp qword ptr [rbp-64], 6
  jne .L16
  .L14x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1
  .L16:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  .L5:
  jmp .L3
  .L2:
  cmp qword ptr [rbp-32], 0
  jne .L18
  .L2x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L19:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataNames
vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataNames:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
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
  mov qword ptr [rbp-16], rdi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L21
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L23
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+88]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataNames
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
  jmp .L24
  .L23:
  cmp qword ptr [rbp-64], 4
  jne .L25
  .L23x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+64]
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataNames
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L26
  .L25:
  cmp qword ptr [rbp-64], 1
  jne .L27
  .L25x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L20
  .L27:
  cmp qword ptr [rbp-64], 2
  jne .L29
  .L27x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L20
  .L29:
  cmp qword ptr [rbp-64], 3
  jne .L31
  .L29x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L20
  .L31:
  cmp qword ptr [rbp-64], 5
  jne .L33
  .L31x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L20
  .L33:
  cmp qword ptr [rbp-64], 6
  jne .L35
  .L33x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L20
  .L35:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  jmp .L22
  .L21:
  cmp qword ptr [rbp-32], 0
  jne .L37
  .L21x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L38
  .L37:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L38:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_headClassName
vuna_Vunac_x46_Driver_x46_Owner_x46_headClassName:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L40
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L41
  .L40:
  cmp qword ptr [rbp-32], 4
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L44
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L45
  .L44:
  lea rax, [rip + rt_zero_ctor]
  .L45:
  jmp .L43
  .L42:
  lea rax, [rip + rt_zero_ctor]
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr_lam49
vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr_lam49:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr
vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L46:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L47
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L48
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr_lam49_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L48:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldOwnerOf
vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L50:
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldName
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_fieldType
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldLabelName]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldClassName]
  mov qword ptr [rbp-176], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldRecordTypeExpr
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-304], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_hasFieldClassName]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_InstName_x46_instanceSymbol
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitHasFieldOwners
vuna_Vunac_x46_Driver_x46_Owner_x46_splitHasFieldOwners:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L51:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L52
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_hasFieldOwnerOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitHasFieldOwners
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L53
  .L52:
  test rbx, rbx
  jne .L54
  .L52x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L55
  .L54:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L55:
  .L53:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitDerivedOwners
vuna_Vunac_x46_Driver_x46_Owner_x46_splitDerivedOwners:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L56:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L57
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_splitNoSpan]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Derive_x46_instHead
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Elab_x46_InstName_x46_instanceSymbol
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDerivedOwners
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L58
  .L57:
  test rbx, rbx
  jne .L59
  .L57x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L60:
  .L58:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnerOf
vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnerOf:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L61:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 4
  jne .L62
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-72]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDerivedOwners
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitHasFieldOwners
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L62:
  test r12, r12
  jne .L64
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rdx+72]
  mov rax, [rdx+80]
  mov rax, [rdx+88]
  mov rdi, [rbp-16]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Driver_x46_Owner_x46_splitDerivedOwners
  .L64:
  cmp r12, 6
  jne .L66
  .L64x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rdi, [rbp-224]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_headClassName
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L68
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  mov rsi, [rbp-224]
  call vuna_Vunac_x46_Elab_x46_InstName_x46_instanceSymbol
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L69
  .L68:
  test rbx, rbx
  jne .L70
  .L68x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L71
  .L70:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-248]
  call rt_trap_case
  .L71:
  .L69:
  jmp .L67
  .L66:
  lea rax, [rip + rt_zero_ctor]
  .L67:
  .L65:
  .L63:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf_lam75
vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf_lam75:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_classMethodName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf
vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L73
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+40]
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf_lam75]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L73:
  lea rax, [rip + rt_zero_ctor]
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDataOwnerOf
vuna_Vunac_x46_Driver_x46_Owner_x46_splitClassDataOwnerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L76:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L77
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L78
  .L77:
  lea rax, [rip + rt_zero_ctor]
  .L78:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnersGo
vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnersGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L80
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnerOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnersGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L80:
  test rbx, rbx
  jne .L82
  .L80x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L83
  .L82:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L83:
  .L81:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf_lam85
vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf_lam85:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf
vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L84:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf_lam85]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitInstanceOwnersGo
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDefOwnerOf_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L86
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L87
  .L86:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L87:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf_lam89
vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf_lam89:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf
vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L88:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf_lam89]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataNames
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Owner_x46_splitClassDataOwnerOf_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L90
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L91
  .L90:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L91:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfDecls
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L92:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDeclNames
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached_lam94
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached_lam94:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached_lam95
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached_lam95:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDefName_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Cache_x46_cachedDefs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Cache_x46_cachedInsts
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtClassName_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Cache_x46_cachedClasses
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Cache_x46_cachedGlobals
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtDataName_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Cache_x46_cachedDatas
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached_lam94]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnersOfCached_lam95]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext_lam101
vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext_lam101:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext
vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L97
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L99
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext_lam101_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Termination_x46_Measure_x46_projectionOfDef
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L102
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L103
  .L102:
  cmp qword ptr [rbp-208], 0
  jne .L104
  .L102x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L96
  .L104:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-208]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_trap_case
  .L105:
  .L103:
  jmp .L100
  .L99:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L100:
  jmp .L98
  .L97:
  cmp qword ptr [rbp-32], 0
  jne .L106
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L107
  .L106:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L107:
  .L98:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext_lam109
vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext_lam109:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Owner_x46_terminationContext
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext
vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L108:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Derive_x46_expandDerivings
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_moduleTerminationContext_lam109_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerName
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerDefs
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerDatas
vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam114
vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam114:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam115
vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam115:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam116
vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam116:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Owner_x46_unitOwnerDatas
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf
vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L113:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam114_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam115_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_entryOwner]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitOwnerEntriesOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Owner_x46_splitMetaOf_lam116_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-112], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Owner_x46_entryOwner]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Owner_x46_splitDataOwnerEntriesOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9540
  mov qword ptr [rbp-160], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-128]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9540
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
