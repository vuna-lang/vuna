.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 29
  .ascii "Vuna.Ir.Analysis.neighborsOf\000"
.Llit_1:
  .quad 31
  .ascii "Vuna.Ir.Analysis.addDependents\000"
.Llit_2:
  .quad 31
  .ascii "Vuna.Ir.Analysis.reverseAdjTbl\000"
.Llit_3:
  .quad 39
  .ascii "Vuna.Ir.Analysis.foldNeighborsPostFuel\000"
.Llit_4:
  .quad 29
  .ascii "Vuna.Ir.Analysis.dfsPostFuel\000"
.Llit_5:
  .quad 27
  .ascii "Vuna.Ir.Analysis.postOrder\000"
.Llit_6:
  .quad 42
  .ascii "Vuna.Ir.Analysis.foldNeighborsCollectFuel\000"
.Llit_7:
  .quad 32
  .ascii "Vuna.Ir.Analysis.dfsCollectFuel\000"
.Llit_8:
  .quad 30
  .ascii "Vuna.Ir.Analysis.collectComps\000"
.Llit_9:
  .quad 29
  .ascii "Vuna.Ir.Analysis.addAllNames\000"
.Llit_10:
  .quad 29
  .ascii "Vuna.Ir.Analysis.filterNames\000"
.Llit_11:
  .quad 25
  .ascii "Vuna.Ir.Analysis.groupOf\000"
.Llit_12:
  .quad 35
  .ascii "Vuna.Ir.Analysis.groupsFromCompsGo\000"
.Llit_13:
  .quad 29
  .ascii "Vuna.Ir.Analysis.indexGroups\000"
.Llit_14:
  .quad 31
  .ascii "Vuna.Ir.Analysis.groupDepIdxGo\000"
.Llit_15:
  .quad 29
  .ascii "Vuna.Ir.Analysis.groupDepIdx\000"
.Llit_16:
  .quad 33
  .ascii "Vuna.Ir.Analysis.addReverseEdges\000"
.Llit_17:
  .quad 29
  .ascii "Vuna.Ir.Analysis.insertReady\000"
.Llit_18:
  .quad 31
  .ascii "Vuna.Ir.Analysis.orderGroupsGo\000"
.Llit_19:
  .quad 28
  .ascii "Vuna.Ir.Analysis.allCovered\000"
.Llit_20:
  .quad 56
  .ascii "SCC grouping dropped definitions (DFS budget exhausted?)"
.Llit_21:
  .quad 27
  .ascii "Vuna.Ir.Analysis.countList\000"
.Llit_22:
  .quad 29
  .ascii "Vuna.Ir.Analysis.orderGroups\000"
.Llit_23:
  .quad 28
  .ascii "Vuna.Ir.Analysis.groupNames\000"
.Llit_24:
  .quad 32
  .ascii "Vuna.Ir.Analysis.reachableNames\000"
.Llit_25:
  .quad 31
  .ascii "Vuna.Ir.Analysis.reachableDefs\000"
.Llit_26:
  .quad 29
  .ascii "Vuna.Ir.Analysis.irStringsOf\000"
.Llit_27:
  .quad 37
  .ascii "Vuna.Ir.Analysis.irStringsOfAltMaybe\000"
.Llit_28:
  .quad 31
  .ascii "Vuna.Ir.Analysis.irFloatLitsOf\000"
.Llit_29:
  .quad 34
  .ascii "Vuna.Ir.Analysis.floatsOfAltMaybe\000"
.Llit_30:
  .quad 28
  .ascii "Vuna.Ir.Analysis.flattenApp\000"
.Llit_31:
  .quad 29
  .ascii "Vuna.Ir.Analysis.irGlobalsOf\000"
.Llit_32:
  .quad 35
  .ascii "Vuna.Ir.Analysis.globalsOfAltMaybe\000"
.Llit_33:
  .quad 30
  .ascii "Vuna.Ir.Analysis.bodyRefCount\000"
.Llit_34:
  .quad 27
  .ascii "Vuna.Ir.Analysis.refsOfDef\000"
.Llit_35:
  .quad 33
  .ascii "Vuna.Ir.Analysis.closeRefsByRefs\000"
.Llit_36:
  .quad 37
  .ascii "Vuna.Ir.Analysis.reachableDefsByRefs\000"
.Llit_37:
  .quad 32
  .ascii "Vuna.Ir.Analysis.irStringsOfDef\000"
.Llit_38:
  .quad 34
  .ascii "Vuna.Ir.Analysis.irFloatLitsOfDef\000"
.Llit_39:
  .quad 39
  .ascii "Vuna.Ir.Analysis.checkUniqueDefNamesGo\000"
.Llit_40:
  .quad 42
  .ascii "duplicate runtime definition name in IR: `"
.Llit_41:
  .quad 1
  .ascii "`"
.Llit_42:
  .quad 33
  .ascii "Vuna.Ir.Analysis.firstBadRecName\000"
.Llit_43:
  .quad 28
  .ascii "Vuna.Ir.Analysis.assembleGo\000"
.Llit_44:
  .quad 36
  .ascii "Vuna.Ir.Analysis.assembleGroupNames\000"
.Llit_45:
  .quad 34
  .ascii "Vuna.Ir.Analysis.irMentionsGlobal\000"
.Llit_46:
  .quad 29
  .ascii "Vuna.Ir.Analysis.anyMentions\000"
.Llit_47:
  .quad 35
  .ascii "Vuna.Ir.Analysis.anyMentionsFields\000"
.Llit_48:
  .quad 33
  .ascii "Vuna.Ir.Analysis.anyMentionsAlts\000"
.Llit_49:
  .quad 33
  .ascii "Vuna.Ir.Analysis.anyMentionsAltM\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf
vuna_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-24]
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L2
  .L1:
  test rbx, rbx
  jne .L3
  .L1x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L4
  .L3:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_addDependents
vuna_Vuna_x46_Ir_x46_Analysis_x46_addDependents:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L5:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L6
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-56]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L8
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  jmp .L9
  .L8:
  cmp qword ptr [rbp-80], 0
  jne .L10
  .L8x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L11
  .L10:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-80]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L11:
  .L9:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-152]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  jmp .L5
  .L6:
  cmp qword ptr [rbp-48], 0
  jne .L12
  .L6x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L13
  .L12:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L13:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reverseAdjTbl
vuna_Vuna_x46_Ir_x46_Analysis_x46_reverseAdjTbl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L15
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_reverseAdjTbl
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_addDependents
  .L15:
  test rbx, rbx
  jne .L17
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L18
  .L17:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_foldNeighborsPostFuel
vuna_Vuna_x46_Ir_x46_Analysis_x46_foldNeighborsPostFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L19:
  test rbx, rbx
  jg .L20
  .L19x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L21
  .L20:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L22
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L23
  .L22:
  cmp qword ptr [rbp-88], 1
  jne .L24
  .L22x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-120]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L26
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L27x
  .L26:
  cmp qword ptr [rbp-144], 0
  jne .L28
  .L26x:
  mov rax, 0
  jmp .L29
  .L28:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-144]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L29:
  .L27:
  test rax, rax
  je .L30
  .L27x:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L19
  .L30:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-192], rax
  mov rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-216]
  mov r8, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsPostFuel
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-48], rax
  jmp .L19
  .L24:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L25:
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsPostFuel
vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsPostFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L32:
  mov rax, [rbp-16]
  test rax, rax
  jg .L33
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L34
  .L33:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L35
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  jmp .L36
  .L35:
  test rbx, rbx
  jne .L37
  .L35x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L38
  .L37:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L38:
  .L36:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_foldNeighborsPostFuel
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_postOrder
vuna_Vuna_x46_Ir_x46_Analysis_x46_postOrder:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L39:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L40
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-64]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L42
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L43x
  .L42:
  cmp qword ptr [rbp-88], 0
  jne .L44
  .L42x:
  mov rax, 0
  jmp .L45
  .L44:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L45:
  .L43:
  test rax, rax
  je .L46
  .L43x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L39
  .L46:
  mov rax, 100000
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-160]
  mov r8, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsPostFuel
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-40], rax
  jmp .L39
  .L40:
  cmp qword ptr [rbp-56], 0
  jne .L48
  .L40x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L49
  .L48:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L49:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_foldNeighborsCollectFuel
vuna_Vuna_x46_Ir_x46_Analysis_x46_foldNeighborsCollectFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L50:
  test rbx, rbx
  jg .L51
  .L50x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L52
  .L51:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L53
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L54
  .L53:
  cmp qword ptr [rbp-88], 1
  jne .L55
  .L53x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-120]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L57
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L58x
  .L57:
  cmp qword ptr [rbp-144], 0
  jne .L59
  .L57x:
  mov rax, 0
  jmp .L60
  .L59:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-144]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L60:
  .L58:
  test rax, rax
  je .L61
  .L58x:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L50
  .L61:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-192], rax
  mov rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-216]
  mov r8, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsCollectFuel
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-48], rax
  jmp .L50
  .L55:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L56:
  .L54:
  .L52:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsCollectFuel
vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsCollectFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L63:
  mov rax, [rbp-16]
  test rax, rax
  jg .L64
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L65
  .L64:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L66
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  jmp .L67
  .L66:
  test rbx, rbx
  jne .L68
  .L66x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L69
  .L68:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L69:
  .L67:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_foldNeighborsCollectFuel
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L65:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_collectComps
vuna_Vuna_x46_Ir_x46_Analysis_x46_collectComps:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L70:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L71
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-64]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L73
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L74x
  .L73:
  cmp qword ptr [rbp-88], 0
  jne .L75
  .L73x:
  mov rax, 0
  jmp .L76
  .L75:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L76:
  .L74:
  test rax, rax
  je .L77
  .L74x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L70
  .L77:
  mov rax, 100000
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-160]
  mov r8, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_dfsCollectFuel
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L70
  .L71:
  cmp qword ptr [rbp-56], 0
  jne .L79
  .L71x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L80
  .L79:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L80:
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_addAllNames
vuna_Vuna_x46_Ir_x46_Analysis_x46_addAllNames:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L82
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-24], rax
  jmp .L81
  .L82:
  cmp qword ptr [rbp-40], 0
  jne .L84
  .L82x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L85
  .L84:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L85:
  .L83:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_filterNames
vuna_Vuna_x46_Ir_x46_Analysis_x46_filterNames:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L86:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L87
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L89
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  test rax, rax
  je .L91
  .L90x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_filterNames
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
  jmp .L92
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L86
  .L92:
  jmp .L88
  .L87:
  cmp qword ptr [rbp-40], 0
  jne .L93
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L94
  .L93:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L94:
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf_lam100
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf_lam100:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L101
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L102
  .L101:
  test rbx, rbx
  jne .L103
  mov rax, 0
  jmp .L104
  .L103:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L104:
  .L102:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf_lam105
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf_lam105:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L106
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L107
  .L106:
  test rbx, rbx
  jne .L108
  mov rax, 0
  jmp .L109
  .L108:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L109:
  .L107:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L95:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L96
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L98
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L99
  .L98:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9414
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf_lam100]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_filterNames
  .L99:
  jmp .L97
  .L96:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9414
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf_lam105]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_filterNames
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupsFromCompsGo
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupsFromCompsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L110:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L111
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-64]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L113
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L114x
  .L113:
  cmp qword ptr [rbp-88], 0
  jne .L115
  .L113x:
  mov rax, 0
  jmp .L116
  .L115:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L116:
  .L114:
  test rax, rax
  je .L117
  .L114x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L110
  .L117:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-64]
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L119
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_groupOf
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_addAllNames
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_groupsFromCompsGo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L120
  .L119:
  cmp qword ptr [rbp-112], 0
  jne .L121
  .L119x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L110
  .L121:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-112]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L122:
  .L120:
  .L118:
  jmp .L112
  .L111:
  cmp qword ptr [rbp-56], 0
  jne .L123
  .L111x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L124
  .L123:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L124:
  .L112:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_indexGroups
vuna_Vuna_x46_Ir_x46_Analysis_x46_indexGroups:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L125:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L126
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-80], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-72]
  mov rbx, rax
  jmp .L125
  .L126:
  cmp qword ptr [rbp-48], 0
  jne .L128
  .L126x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
  .L128:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L129:
  .L127:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupDepIdxGo
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupDepIdxGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L130:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L131
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-72]
  mov rdx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L133
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  cmp rax, rbx
  jne .L135
  mov rax, 1
  jmp .L136x
  .L135:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-104]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L137
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L138
  .L137:
  cmp qword ptr [rbp-120], 0
  jne .L139
  .L137x:
  mov rax, 0
  jmp .L140
  .L139:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-120]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_trap_case
  .L140:
  .L138:
  .L136:
  test rax, rax
  je .L141
  .L136x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L130
  .L141:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9418
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  jmp .L130
  .L133:
  cmp qword ptr [rbp-96], 0
  jne .L143
  .L133x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L130
  .L143:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-96]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_trap_case
  .L144:
  .L134:
  jmp .L132
  .L131:
  cmp qword ptr [rbp-64], 0
  jne .L145
  .L131x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
  .L145:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L146:
  .L132:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupDepIdx
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupDepIdx:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L147:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_neighborsOf_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L148
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L149
  .L148:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L149:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9417
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-120]
  mov rcx, [rbp-144]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_groupDepIdxGo
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_addReverseEdges_lam151
vuna_Vuna_x46_Ir_x46_Analysis_x46_addReverseEdges_lam151:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rax
  mov rdx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L152
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  jmp .L153
  .L152:
  test rbx, rbx
  jne .L154
  lea rax, [rip + rt_zero_ctor]
  jmp .L155
  .L154:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L155:
  .L153:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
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
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-120]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9418
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_addReverseEdges
vuna_Vuna_x46_Ir_x46_Analysis_x46_addReverseEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L150:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_addReverseEdges_lam151]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_insertReady
vuna_Vuna_x46_Ir_x46_Analysis_x46_insertReady:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L156:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L157
  mov rdx, [rbp-32]
  mov r12, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, r12
  jg .L159
  mov qword ptr [rbp-64], rbx
  mov qword ptr [rbp-72], r12
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r12
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L160
  .L159:
  mov qword ptr [rbp-112], r12
  mov rdi, rbx
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_insertReady
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r12
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L160:
  jmp .L158
  .L157:
  test r13, r13
  jne .L161
  .L157x:
  mov qword ptr [rbp-136], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L162
  .L161:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L162:
  .L158:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo_lam176
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo_lam176:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-40], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rax
  mov rdx, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L177
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  jmp .L178
  .L177:
  test rbx, rbx
  jne .L179
  mov rax, 0
  jmp .L180
  .L179:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L180:
  .L178:
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9418
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo_lam181
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo_lam181:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rdx
  mov rdx, rax
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L182
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  jmp .L183
  .L182:
  test rbx, rbx
  jne .L184
  mov rax, 0
  jmp .L185
  .L184:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L185:
  .L183:
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L186
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_insertReady
  jmp .L187
  .L186:
  mov rax, [rbp-24]
  .L187:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L163:
  test r12, r12
  jg .L164
  .L163x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_array_empty
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L165
  .L164:
  test rbx, rbx
  jne .L166
  .L164x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L167
  .L166:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L168
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_array_empty
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L169
  .L168:
  cmp qword ptr [rbp-144], 1
  jne .L170
  .L168x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-184]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L172
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  jmp .L173
  .L172:
  cmp qword ptr [rbp-208], 0
  jne .L174
  .L172x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L175
  .L174:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-208]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_trap_case
  .L175:
  .L173:
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo_lam176]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo_lam181]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-304], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-48], rax
  sub rbx, 1
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-184]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L188
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  jmp .L189
  .L188:
  cmp qword ptr [rbp-328], 0
  jne .L190
  .L188x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L191
  .L190:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-328]
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_trap_case
  .L191:
  .L189:
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-24], rax
  jmp .L163
  .L170:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-144]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L171:
  .L169:
  .L167:
  .L165:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_allCovered
vuna_Vuna_x46_Ir_x46_Analysis_x46_allCovered:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L192:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L193
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-48]
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L195
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L196x
  .L195:
  cmp qword ptr [rbp-72], 0
  jne .L197
  .L195x:
  mov rax, 0
  jmp .L198
  .L197:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L198:
  .L196:
  test rax, rax
  je .L199
  .L196x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L192
  .L199:
  mov rax, 0
  .L200:
  jmp .L194
  .L193:
  cmp qword ptr [rbp-40], 0
  jne .L201
  .L193x:
  mov rax, 1
  jmp .L202
  .L201:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L202:
  .L194:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_checkGroupsCover
vuna_Vuna_x46_Ir_x46_Analysis_x46_checkGroupsCover:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L203:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9449
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9414
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_allCovered
  test rax, rax
  je .L204
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L205
  .L204:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternalDiag
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L205:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_countList
vuna_Vuna_x46_Ir_x46_Analysis_x46_countList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L206:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L207
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_countList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L207:
  test rbx, rbx
  jne .L209
  .L207x:
  mov rax, 0
  jmp .L210
  .L209:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L210:
  .L208:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam212
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam212:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam213
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam213:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_groupDepIdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam214
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam214:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L215
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L216
  .L215:
  test rbx, rbx
  jne .L217
  mov rax, 0
  jmp .L218
  .L217:
  lea rdi, [rip + .Llit_22]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L218:
  .L216:
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups
vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L211:
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_indexGroups
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9446
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam212_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9417
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9451
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam213]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9417
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9448
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9417
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9450
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups_lam214]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9423
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_countList
  mov qword ptr [rbp-320], rax
  mov rax, 1
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_countList
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov rdx, [rbp-352]
  mov rcx, [rbp-360]
  mov r8, [rbp-368]
  mov r9, [rbp-376]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroupsGo
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam221
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam221:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L222
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L223
  .L222:
  test rbx, rbx
  jne .L224
  mov rax, 0
  jmp .L225
  .L224:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L225:
  .L223:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam220
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam220:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam221]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam226
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam226:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_checkGroupsCover
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames
vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L219:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9414
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam220]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_reverseAdjTbl
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-200]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_postOrder
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, [rbp-272]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_collectComps
  mov qword ptr [rbp-288], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  call vuna_Base_x46_Data_x46_List_x46_concatMap_x36_s9445
  mov qword ptr [rbp-304], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-352], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov rdx, [rbp-352]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_groupsFromCompsGo
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_orderGroups
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames_lam226]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableNames
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableNames:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L227:
  test rbx, rbx
  jg .L228
  .L227x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L229
  .L228:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L230
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L231
  .L230:
  cmp qword ptr [rbp-56], 1
  jne .L232
  .L230x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-64]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L234
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L235x
  .L234:
  cmp qword ptr [rbp-88], 0
  jne .L236
  .L234x:
  mov rax, 0
  jmp .L237
  .L236:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, [rbp-88]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L237:
  .L235:
  test rax, rax
  je .L238
  .L235x:
  sub rbx, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L227
  .L238:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-136], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-64]
  mov rdx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L240
  sub rbx, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-40], rax
  jmp .L227
  .L240:
  cmp qword ptr [rbp-152], 1
  jne .L242
  .L240x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  sub rbx, 1
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L244
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+64]
  mov rax, [rbp-200]
  jmp .L245
  .L244:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L245:
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-40], rax
  jmp .L227
  .L242:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, [rbp-152]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_trap_case
  .L243:
  .L241:
  .L239:
  jmp .L233
  .L232:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L233:
  .L231:
  .L229:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam247
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam247:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L248
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-40]
  jmp .L249
  .L248:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L249:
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam250
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam250:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L251
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-56]
  jmp .L252
  .L251:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L252:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L253
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L254
  .L253:
  test rbx, rbx
  jne .L255
  mov rax, 0
  jmp .L256
  .L255:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-136]
  call rt_trap_case
  .L256:
  .L254:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L246:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam247_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-88], rax
  mov rax, 8
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_countList
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-112], rax
  mov rdi, 0
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9452
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableNames
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs_lam250]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L257:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 11
  jne .L258
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L259
  .L258:
  cmp qword ptr [rbp-32], 10
  jne .L260
  .L258x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L261
  .L260:
  cmp qword ptr [rbp-32], 8
  jne .L262
  .L260x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L263
  .L262:
  cmp qword ptr [rbp-32], 5
  jne .L264
  .L262x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L265
  .L264:
  cmp qword ptr [rbp-32], 1
  jne .L266
  .L264x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L267
  .L266:
  cmp qword ptr [rbp-32], 0
  jne .L268
  .L266x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L269
  .L268:
  cmp qword ptr [rbp-32], 20
  jne .L270
  .L268x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L257
  .L270:
  cmp qword ptr [rbp-32], 19
  jne .L272
  .L270x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L272:
  cmp qword ptr [rbp-32], 18
  jne .L274
  .L272x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAltMaybe
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAltMaybe
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAltMaybe
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L274:
  cmp qword ptr [rbp-32], 17
  jne .L276
  .L274x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt_1]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L276:
  cmp qword ptr [rbp-32], 16
  jne .L278
  .L276x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L278:
  cmp qword ptr [rbp-32], 15
  jne .L280
  .L278x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L257
  .L280:
  cmp qword ptr [rbp-32], 14
  jne .L282
  .L280x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L282:
  cmp qword ptr [rbp-32], 13
  jne .L284
  .L282x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L257
  .L284:
  cmp qword ptr [rbp-32], 12
  jne .L286
  .L284x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L286:
  cmp qword ptr [rbp-32], 7
  jne .L288
  .L286x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L257
  .L288:
  cmp qword ptr [rbp-32], 6
  jne .L290
  .L288x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf_1]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L290:
  cmp qword ptr [rbp-32], 4
  jne .L292
  .L290x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField_1]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-600], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L292:
  cmp qword ptr [rbp-32], 3
  jne .L294
  .L292x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-624]
  mov qword ptr [rbp-16], rax
  jmp .L257
  .L294:
  cmp qword ptr [rbp-32], 2
  jne .L296
  .L294x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-680], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf_1]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L296:
  cmp qword ptr [rbp-32], 9
  jne .L298
  .L296x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L299
  .L298:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L299:
  .L297:
  .L295:
  .L293:
  .L291:
  .L289:
  .L287:
  .L285:
  .L283:
  .L281:
  .L279:
  .L277:
  .L275:
  .L273:
  .L271:
  .L269:
  .L267:
  .L265:
  .L263:
  .L261:
  .L259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField
vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfField:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L300:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt
vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L301:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAltMaybe
vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAltMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L302:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L303
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfAlt
  .L303:
  test rbx, rbx
  jne .L305
  .L303x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L306
  .L305:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L306:
  .L304:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L307:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 10
  jne .L308
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L309
  .L308:
  cmp qword ptr [rbp-32], 9
  jne .L310
  .L308x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L311
  .L310:
  cmp qword ptr [rbp-32], 8
  jne .L312
  .L310x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L313
  .L312:
  cmp qword ptr [rbp-32], 5
  jne .L314
  .L312x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L315
  .L314:
  cmp qword ptr [rbp-32], 1
  jne .L316
  .L314x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L317
  .L316:
  cmp qword ptr [rbp-32], 0
  jne .L318
  .L316x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L319
  .L318:
  cmp qword ptr [rbp-32], 20
  jne .L320
  .L318x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L307
  .L320:
  cmp qword ptr [rbp-32], 19
  jne .L322
  .L320x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L322:
  cmp qword ptr [rbp-32], 18
  jne .L324
  .L322x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAltMaybe
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAltMaybe
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAltMaybe
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L324:
  cmp qword ptr [rbp-32], 17
  jne .L326
  .L324x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt_1]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L326:
  cmp qword ptr [rbp-32], 16
  jne .L328
  .L326x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L328:
  cmp qword ptr [rbp-32], 15
  jne .L330
  .L328x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L307
  .L330:
  cmp qword ptr [rbp-32], 14
  jne .L332
  .L330x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L332:
  cmp qword ptr [rbp-32], 13
  jne .L334
  .L332x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L307
  .L334:
  cmp qword ptr [rbp-32], 12
  jne .L336
  .L334x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L336:
  cmp qword ptr [rbp-32], 7
  jne .L338
  .L336x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L307
  .L338:
  cmp qword ptr [rbp-32], 6
  jne .L340
  .L338x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf_1]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L340:
  cmp qword ptr [rbp-32], 4
  jne .L342
  .L340x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField_1]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-600], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L342:
  cmp qword ptr [rbp-32], 3
  jne .L344
  .L342x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-624]
  mov qword ptr [rbp-16], rax
  jmp .L307
  .L344:
  cmp qword ptr [rbp-32], 2
  jne .L346
  .L344x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-680], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf_1]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L346:
  cmp qword ptr [rbp-32], 11
  jne .L348
  .L346x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L349
  .L348:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L349:
  .L347:
  .L345:
  .L343:
  .L341:
  .L339:
  .L337:
  .L335:
  .L333:
  .L331:
  .L329:
  .L327:
  .L325:
  .L323:
  .L321:
  .L319:
  .L317:
  .L315:
  .L313:
  .L311:
  .L309:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField
vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfField:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L350:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt
vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L351:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAltMaybe
vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAltMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L352:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L353
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_floatsOfAlt
  .L353:
  test rbx, rbx
  jne .L355
  .L353x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L356
  .L355:
  lea rdi, [rip + .Llit_29]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L356:
  .L354:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L357:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L358
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L359
  .L358:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L359:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-176], 0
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
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L360:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 11
  jne .L361
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L362
  .L361:
  cmp qword ptr [rbp-32], 10
  jne .L363
  .L361x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L364
  .L363:
  cmp qword ptr [rbp-32], 9
  jne .L365
  .L363x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L366
  .L365:
  cmp qword ptr [rbp-32], 8
  jne .L367
  .L365x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L368
  .L367:
  cmp qword ptr [rbp-32], 5
  jne .L369
  .L367x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L370
  .L369:
  cmp qword ptr [rbp-32], 0
  jne .L371
  .L369x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L372
  .L371:
  cmp qword ptr [rbp-32], 15
  jne .L373
  .L371x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L360
  .L373:
  cmp qword ptr [rbp-32], 20
  jne .L375
  .L373x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L360
  .L375:
  cmp qword ptr [rbp-32], 19
  jne .L377
  .L375x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L377:
  cmp qword ptr [rbp-32], 18
  jne .L379
  .L377x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAltMaybe
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAltMaybe
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAltMaybe
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L379:
  cmp qword ptr [rbp-32], 17
  jne .L381
  .L379x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt_1]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L381:
  cmp qword ptr [rbp-32], 16
  jne .L383
  .L381x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L383:
  cmp qword ptr [rbp-32], 14
  jne .L385
  .L383x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L385:
  cmp qword ptr [rbp-32], 13
  jne .L387
  .L385x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L360
  .L387:
  cmp qword ptr [rbp-32], 12
  jne .L389
  .L387x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L389:
  cmp qword ptr [rbp-32], 7
  jne .L391
  .L389x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L360
  .L391:
  cmp qword ptr [rbp-32], 6
  jne .L393
  .L391x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf_1]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L393:
  cmp qword ptr [rbp-32], 4
  jne .L395
  .L393x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField_1]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-600], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L395:
  cmp qword ptr [rbp-32], 3
  jne .L397
  .L395x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-624]
  mov qword ptr [rbp-16], rax
  jmp .L360
  .L397:
  cmp qword ptr [rbp-32], 2
  jne .L399
  .L397x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-680], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf_1]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMapGo
  .L399:
  cmp qword ptr [rbp-32], 1
  jne .L401
  .L399x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L402
  .L401:
  lea rdi, [rip + .Llit_31]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L402:
  .L400:
  .L398:
  .L396:
  .L394:
  .L392:
  .L390:
  .L388:
  .L386:
  .L384:
  .L382:
  .L380:
  .L378:
  .L376:
  .L374:
  .L372:
  .L370:
  .L368:
  .L366:
  .L364:
  .L362:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField
vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfField:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L403:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt
vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L404:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAltMaybe
vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAltMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L405:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L406
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_globalsOfAlt
  .L406:
  test rbx, rbx
  jne .L408
  .L406x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L409
  .L408:
  lea rdi, [rip + .Llit_32]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L409:
  .L407:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_bodyRefCount
vuna_Vuna_x46_Ir_x46_Analysis_x46_bodyRefCount:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L410:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L411
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_countList
  .L411:
  test rbx, rbx
  jne .L413
  .L411x:
  mov rax, 0
  jmp .L414
  .L413:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L414:
  .L412:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_refsOfDef
vuna_Vuna_x46_Ir_x46_Analysis_x46_refsOfDef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L415:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L416
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L417
  .L416:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  call rt_trap_case
  .L417:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L418
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L420
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-184]
  jmp .L421
  .L420:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, [rbp-160]
  mov rdx, [rbp-152]
  call rt_trap_case
  .L421:
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_filter
  .L418:
  cmp rbx, 1
  jne .L422
  .L418x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irGlobalsOf
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 0
  jne .L424
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-296]
  jmp .L425
  .L424:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, [rbp-272]
  mov rdx, [rbp-264]
  call rt_trap_case
  .L425:
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L422:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  call rt_trap_case
  .L423:
  .L419:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_closeRefsByRefs
vuna_Vuna_x46_Ir_x46_Analysis_x46_closeRefsByRefs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L426:
  test rbx, rbx
  jg .L427
  .L426x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L428
  .L427:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L429
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L430
  .L429:
  cmp qword ptr [rbp-64], 1
  jne .L431
  .L429x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-72]
  mov rdx, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L433
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L434x
  .L433:
  cmp qword ptr [rbp-96], 0
  jne .L435
  .L433x:
  mov rax, 0
  jmp .L436
  .L435:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, [rbp-96]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_trap_case
  .L436:
  .L434:
  test rax, rax
  je .L437
  .L434x:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L426
  .L437:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-72]
  mov rdx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L439
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-48], rax
  jmp .L426
  .L439:
  cmp qword ptr [rbp-120], 1
  jne .L441
  .L439x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_refsOfDef
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  mov rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-32], rax
  jmp .L426
  .L441:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, [rbp-120]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_trap_case
  .L442:
  .L440:
  .L438:
  jmp .L432
  .L431:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L432:
  .L430:
  .L428:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam444
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam444:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L445
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-40]
  jmp .L446
  .L445:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L446:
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam447
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam447:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L448
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-56]
  jmp .L449
  .L448:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call rt_trap_case
  .L449:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L450
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L451
  .L450:
  test rbx, rbx
  jne .L452
  mov rax, 0
  jmp .L453
  .L452:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-136]
  call rt_trap_case
  .L453:
  .L451:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs
vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L443:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam444_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-80], rax
  mov rax, 8
  mov r11, [rbp-24]
  add rax, r11
  mov qword ptr [rbp-88], rax
  mov rdi, 0
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9457
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_closeRefsByRefs
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs_lam447]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfDef
vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOfDef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L454:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L455
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L456
  .L455:
  lea rdi, [rip + .Llit_37]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L456:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L457
  lea rax, [rip + rt_zero_ctor]
  jmp .L458
  .L457:
  cmp rbx, 1
  jne .L459
  .L457x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irStringsOf
  .L459:
  lea rdi, [rip + .Llit_37]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-120]
  call rt_trap_case
  .L460:
  .L458:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef
vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L461:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L462
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+48]
  mov rax, [rdx+56]
  mov rax, [rdx+64]
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L463
  .L462:
  lea rdi, [rip + .Llit_38]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L463:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L464
  lea rax, [rip + rt_zero_ctor]
  jmp .L465
  .L464:
  cmp rbx, 1
  jne .L466
  .L464x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOf
  .L466:
  lea rdi, [rip + .Llit_38]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-120]
  call rt_trap_case
  .L467:
  .L465:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_checkUniqueDefNamesGo
vuna_Vuna_x46_Ir_x46_Analysis_x46_checkUniqueDefNamesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L468:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L469
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-48]
  mov rdx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L471
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L472x
  .L471:
  cmp qword ptr [rbp-72], 0
  jne .L473
  .L471x:
  mov rax, 0
  jmp .L474
  .L473:
  lea rdi, [rip + .Llit_39]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L474:
  .L472:
  test rax, rax
  je .L475
  .L472x:
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_41]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L475:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9443
  mov qword ptr [rbp-24], rax
  jmp .L468
  .L469:
  cmp qword ptr [rbp-40], 0
  jne .L477
  .L469x:
  mov rax, 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L478
  .L477:
  lea rdi, [rip + .Llit_39]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L478:
  .L470:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_checkUniqueDefNames
vuna_Vuna_x46_Ir_x46_Analysis_x46_checkUniqueDefNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L479:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_checkUniqueDefNamesGo
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_firstBadRecName
vuna_Vuna_x46_Ir_x46_Analysis_x46_firstBadRecName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L480:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L481
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L483
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L484
  .L483:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L484:
  test rax, rax
  je .L485
  .L484x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L480
  .L485:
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L486:
  jmp .L482
  .L481:
  cmp qword ptr [rbp-40], 0
  jne .L487
  .L481x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L488
  .L487:
  lea rdi, [rip + .Llit_42]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L488:
  .L482:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo_lam511
vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo_lam511:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+16], rax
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo_lam510
vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo_lam510:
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
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo_lam511]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo
vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L489:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L490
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
  mov r13, rax
  cmp r13, 1
  jne .L492
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L494
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9433
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L496
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  jmp .L497
  .L496:
  test r12, r12
  jne .L498
  .L496x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L499
  .L498:
  lea rdi, [rip + .Llit_43]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L499:
  .L497:
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_List_x46_memName
  jmp .L495
  .L494:
  mov rax, 1
  .L495:
  jmp .L493
  .L492:
  test r13, r13
  jne .L500
  .L492x:
  mov rax, 0
  jmp .L501
  .L500:
  lea rdi, [rip + .Llit_43]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L501:
  .L493:
  test rax, rax
  je .L502
  .L493x:
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_firstBadRecName
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L504
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L506
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r11, [rdi]
  call r11
  jmp .L507
  .L506:
  sub rsp, 8
  mov rax, [rbp-208]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-200]
  call rt_apply
  add rsp, 16
  .L507:
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-224], rax
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_array_empty
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, rax
  mov qword ptr [rbp-272], 0
  call rt_array_insert_at
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErrDefAt
  jmp .L505
  .L504:
  test rbx, rbx
  jne .L508
  .L504x:
  mov rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L509
  .L508:
  lea rdi, [rip + .Llit_43]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_trap_case
  .L509:
  .L505:
  jmp .L503
  .L502:
  mov rax, 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L503:
  mov qword ptr [rbp-376], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo_lam510]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L490:
  test r14, r14
  jne .L512
  .L490x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  jmp .L513
  .L512:
  lea rdi, [rip + .Llit_43]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L513:
  .L491:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGroupNames
vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGroupNames:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L514:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_groupNames
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L515
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9415
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9413
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_assembleGo
  .L515:
  cmp rbx, 1
  jne .L517
  .L515x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L518
  .L517:
  lea rdi, [rip + .Llit_44]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L518:
  .L516:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L519:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L520
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L520:
  cmp qword ptr [rbp-40], 19
  jne .L522
  .L520x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L524
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L526
  mov rax, 1
  jmp .L527
  .L526:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentions
  .L527:
  jmp .L525
  .L524:
  cmp qword ptr [rbp-104], 0
  jne .L528
  .L524x:
  mov rax, 0
  jmp .L529
  .L528:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L529:
  .L525:
  jmp .L523
  .L522:
  cmp qword ptr [rbp-40], 18
  jne .L530
  .L522x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L532
  mov rax, 1
  jmp .L533
  .L532:
  mov rdi, [rbp-16]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAltM
  test rax, rax
  je .L534
  mov rax, 1
  jmp .L535
  .L534:
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAltM
  test rax, rax
  je .L536
  mov rax, 1
  jmp .L537
  .L536:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAltM
  .L537:
  .L535:
  .L533:
  jmp .L531
  .L530:
  cmp qword ptr [rbp-40], 17
  jne .L538
  .L530x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L540
  mov rax, 1
  jmp .L541
  .L540:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAlts
  .L541:
  jmp .L539
  .L538:
  cmp qword ptr [rbp-40], 16
  jne .L542
  .L538x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L544
  mov rax, 1
  jmp .L545
  .L544:
  mov rdi, [rbp-16]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L546
  mov rax, 1
  jmp .L547
  .L546:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L547:
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-40], 14
  jne .L548
  .L542x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-232]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L550
  mov rax, 1
  jmp .L551
  .L550:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L551:
  jmp .L549
  .L548:
  cmp qword ptr [rbp-40], 13
  jne .L552
  .L548x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L552:
  cmp qword ptr [rbp-40], 12
  jne .L554
  .L552x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-280]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L556
  mov rax, 1
  jmp .L557
  .L556:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L557:
  jmp .L555
  .L554:
  cmp qword ptr [rbp-40], 7
  jne .L558
  .L554x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L558:
  cmp qword ptr [rbp-40], 6
  jne .L560
  .L558x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L562
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L564
  mov rax, 1
  jmp .L565
  .L564:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentions
  .L565:
  jmp .L563
  .L562:
  cmp qword ptr [rbp-344], 0
  jne .L566
  .L562x:
  mov rax, 0
  jmp .L567
  .L566:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, [rbp-344]
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  call rt_trap_case
  .L567:
  .L563:
  jmp .L561
  .L560:
  cmp qword ptr [rbp-40], 4
  jne .L568
  .L560x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L570
  mov rax, 1
  jmp .L571
  .L570:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-384]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsFields
  .L571:
  jmp .L569
  .L568:
  cmp qword ptr [rbp-40], 3
  jne .L572
  .L568x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L572:
  cmp qword ptr [rbp-40], 2
  jne .L574
  .L572x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 1
  jne .L576
  mov rdx, [rbp-464]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L578
  mov rax, 1
  jmp .L579
  .L578:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-488]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentions
  .L579:
  jmp .L577
  .L576:
  cmp qword ptr [rbp-472], 0
  jne .L580
  .L576x:
  mov rax, 0
  jmp .L581
  .L580:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, [rbp-472]
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  call rt_trap_case
  .L581:
  .L577:
  jmp .L575
  .L574:
  cmp qword ptr [rbp-40], 1
  jne .L582
  .L574x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L582:
  mov rax, 0
  .L583:
  .L575:
  .L573:
  .L569:
  .L561:
  .L559:
  .L555:
  .L553:
  .L549:
  .L543:
  .L539:
  .L531:
  .L523:
  .L521:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentions
vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentions:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L584:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L585
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L587
  mov rax, 1
  jmp .L588
  .L587:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L584
  .L588:
  jmp .L586
  .L585:
  cmp qword ptr [rbp-40], 0
  jne .L589
  .L585x:
  mov rax, 0
  jmp .L590
  .L589:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L590:
  .L586:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsFields
vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsFields:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L591:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L592
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L594
  mov rax, 1
  jmp .L595
  .L594:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L591
  .L595:
  jmp .L593
  .L592:
  cmp qword ptr [rbp-40], 0
  jne .L596
  .L592x:
  mov rax, 0
  jmp .L597
  .L596:
  lea rdi, [rip + .Llit_47]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L597:
  .L593:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAlts
vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L598:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L599
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  test rax, rax
  je .L601
  mov rax, 1
  jmp .L602
  .L601:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L598
  .L602:
  jmp .L600
  .L599:
  cmp qword ptr [rbp-40], 0
  jne .L603
  .L599x:
  mov rax, 0
  jmp .L604
  .L603:
  lea rdi, [rip + .Llit_48]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L604:
  .L600:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAltM
vuna_Vuna_x46_Ir_x46_Analysis_x46_anyMentionsAltM:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L605:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L606
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irMentionsGlobal
  .L606:
  test rbx, rbx
  jne .L608
  .L606x:
  mov rax, 0
  jmp .L609
  .L608:
  lea rdi, [rip + .Llit_49]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L609:
  .L607:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef
vuna_gv_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Ir_x46_Analysis_x46_irFloatLitsOfDef
.section .note.GNU-stack,"",@progbits
