.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 11
  .ascii "PKG_Invalid"
.Llit_1:
  .quad 2
  .ascii ": "
.Llit_2:
  .quad 3
  .ascii "off"
.Llit_3:
  .quad 4
  .ascii "warn"
.Llit_4:
  .quad 5
  .ascii "error"
.Llit_5:
  .quad 38
  .ascii "Vunac.Driver.CheckPolicy.isWarnCodeGo\000"
.Llit_6:
  .quad 38
  .ascii "Vunac.Driver.CheckPolicy.parseRulesGo\000"
.Llit_7:
  .quad 35
  .ascii "unknown or non-warning check rule `"
.Llit_8:
  .quad 39
  .ascii "` (only UN_ warnings can be configured)"
.Llit_9:
  .quad 22
  .ascii "invalid severity for `"
.Llit_10:
  .quad 30
  .ascii "`: expected off | warn | error"
.Llit_11:
  .quad 40
  .ascii "Vunac.Driver.CheckPolicy.lookupSeverity\000"
.Llit_12:
  .quad 41
  .ascii "Vunac.Driver.CheckPolicy.applyCheckRules\000"
.Llit_13:
  .quad 36
  .ascii "Vunac.Driver.CheckPolicy.firstSpace\000"
.Llit_14:
  .quad 37
  .ascii "Vunac.Driver.CheckPolicy.directiveOf\000"
.Llit_15:
  .quad 0
  .ascii ""
.Llit_16:
  .quad 41
  .ascii "Vunac.Driver.CheckPolicy.validateTargets\000"
.Llit_17:
  .quad 3
  .ascii "all"
.Llit_18:
  .quad 10
  .ascii "vuna-check"
.Llit_19:
  .quad 20
  .ascii "unknown check rule `"
.Llit_20:
  .quad 10
  .ascii "` on line "
.Llit_21:
  .quad 37
  .ascii "Vunac.Driver.CheckPolicy.parseTarget\000"
.Llit_22:
  .quad 28
  .ascii "missing rule target on line "
.Llit_23:
  .quad 1
  .ascii " "
.Llit_24:
  .quad 1
  .ascii ","
.Llit_25:
  .quad 39
  .ascii "Vunac.Driver.CheckPolicy.parseComments\000"
.Llit_26:
  .quad 11
  .ascii "vuna-check:"
.Llit_27:
  .quad 11
  .ascii "ignore-file"
.Llit_28:
  .quad 17
  .ascii "disable-next-line"
.Llit_29:
  .quad 12
  .ascii "disable-line"
.Llit_30:
  .quad 7
  .ascii "disable"
.Llit_31:
  .quad 6
  .ascii "enable"
.Llit_32:
  .quad 19
  .ascii "unknown directive `"
.Llit_33:
  .quad 1
  .ascii "`"
.Llit_34:
  .quad 15
  .ascii "empty directive"
.Llit_35:
  .quad 33
  .ascii "Vunac.Driver.CheckPolicy.anyLine\000"
.Llit_36:
  .quad 43
  .ascii "Vunac.Driver.CheckPolicy.eventSuppressedGo\000"
.section .text
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_severityOf
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_severityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L2
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L3
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L4
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L5
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L6
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L7
  .L6:
  lea rax, [rip + rt_zero_ctor]
  .L7:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCodeGo
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCodeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L9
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
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L11
  mov rax, 1
  jmp .L12
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L8
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L9x:
  mov rax, 0
  jmp .L14
  .L13:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L14:
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCode
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCode:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L15:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCodeGo
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseRulesGo
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseRulesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L16:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L17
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
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCode
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L19
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L20
  .L19:
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_severityOf
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L21
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L22
  .L21:
  cmp qword ptr [rbp-152], 1
  jne .L23
  .L21x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  jmp .L16
  .L23:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-152]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_trap_case
  .L24:
  .L22:
  .L20:
  jmp .L18
  .L17:
  cmp qword ptr [rbp-48], 0
  jne .L25
  .L17x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L26
  .L25:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L26:
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckRules
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckRules:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseRulesGo
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_lookupSeverity
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_lookupSeverity:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L28:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L29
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
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L31
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L32
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L28
  .L32:
  jmp .L30
  .L29:
  cmp qword ptr [rbp-40], 0
  jne .L33
  .L29x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L34
  .L33:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L34:
  .L30:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_applyCheckRules
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_applyCheckRules:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L35:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L36
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCode
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L38
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_applyCheckRules
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L39
  .L38:
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_lookupSeverity
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L40
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L35
  .L40:
  cmp qword ptr [rbp-144], 2
  jne .L42
  .L40x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  lea rax, [rip + rt_zero_ctor]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+32]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+40]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+48]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+56]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+72]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+80]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+88]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+96]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+104]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+112]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+120]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_applyCheckRules
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L43
  .L42:
  cmp qword ptr [rbp-144], 1
  jne .L44
  .L42x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_applyCheckRules
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L45
  .L44:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-144]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L45:
  .L43:
  .L41:
  .L39:
  jmp .L37
  .L36:
  cmp qword ptr [rbp-40], 0
  jne .L46
  .L36x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L47
  .L46:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L47:
  .L37:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_emptyCheckSuppression
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_emptyCheckSuppression:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_firstSpace
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_firstSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L49
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 32
  jne .L51
  mov rax, 1
  jmp .L52x
  .L51:
  mov r11, [rbp-48]
  mov r10, 9
  xor rax, rax
  cmp r11, r10
  sete al
  .L52:
  test rax, rax
  je .L53
  .L52x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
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
  jmp .L54
  .L53:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L48
  .L54:
  jmp .L50
  .L49:
  cmp qword ptr [rbp-40], 0
  jne .L55
  .L49x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L56:
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_directiveOf
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_directiveOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L57:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_firstSpace
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L58
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call rt_strPack
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_String_x46_trim
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L59
  .L58:
  test rbx, rbx
  jne .L60
  .L58x:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_trim
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L61
  .L60:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L61:
  .L59:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets_lam69
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets_lam69:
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
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L63
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_eq
  test rax, rax
  je .L65
  mov rax, 1
  jmp .L66x
  .L65:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_isWarnCode
  .L66:
  test rax, rax
  je .L67
  .L66x:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets_lam69]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L67:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_20]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L68:
  jmp .L64
  .L63:
  test rbx, rbx
  jne .L70
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L71
  .L70:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L71:
  .L64:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget_lam73
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget_lam73:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_neq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget_lam73_1]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_String_x46_split_2]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L74
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L75
  .L74:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L75:
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L76
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L76:
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_validateTargets
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseComments
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseComments:
  push rbp
  mov rbp, rsp
  sub rsp, 1104
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L79
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_spanStartLine
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_String_x46_trim
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L81
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L78
  .L81:
  mov rax, 11
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_String_x46_byteLength
  mov qword ptr [rbp-144], rax
  mov rax, 11
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_nat_sub
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_String_x46_substring
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_String_x46_trim
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_directiveOf
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L83
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L85
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rax, 1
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
  mov rax, [rbp-272]
  mov qword ptr [rbp-24], rax
  jmp .L78
  .L85:
  mov rax, [rbp-232]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L87
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L89
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L90
  .L89:
  cmp qword ptr [rbp-328], 0
  jne .L91
  .L89x:
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-368]
  mov rax, [rdx]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  add rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-376]
  mov qword ptr [rbp-24], rax
  jmp .L78
  .L91:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-328]
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_trap_case
  .L92:
  .L90:
  jmp .L88
  .L87:
  mov rax, [rbp-232]
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L93
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L95
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L96
  .L95:
  cmp qword ptr [rbp-504], 0
  jne .L97
  .L95x:
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-544]
  mov rax, [rdx]
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-552]
  mov qword ptr [rbp-24], rax
  jmp .L78
  .L97:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-504]
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  call rt_trap_case
  .L98:
  .L96:
  jmp .L94
  .L93:
  mov rax, [rbp-232]
  mov qword ptr [rbp-656], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L99
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 1
  jne .L101
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L102
  .L101:
  cmp qword ptr [rbp-680], 0
  jne .L103
  .L101x:
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-720]
  mov rax, [rdx]
  mov rdx, [rbp-728]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-760], rax
  mov rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-720]
  mov rax, [rdx+16]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-728]
  mov qword ptr [rbp-24], rax
  jmp .L78
  .L103:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-680]
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  call rt_trap_case
  .L104:
  .L102:
  jmp .L100
  .L99:
  mov rax, [rbp-232]
  mov qword ptr [rbp-840], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L105
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseTarget
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  cmp qword ptr [rbp-864], 1
  jne .L107
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L108
  .L107:
  cmp qword ptr [rbp-864], 0
  jne .L109
  .L107x:
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-904]
  mov rax, [rdx]
  mov rdx, [rbp-912]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-944], rax
  mov rax, 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-944]
  mov rdx, [rbp-968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-976], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-936]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-904]
  mov rax, [rdx+16]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-912]
  mov qword ptr [rbp-24], rax
  jmp .L78
  .L109:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-864]
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  call rt_trap_case
  .L110:
  .L108:
  jmp .L106
  .L105:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  call rt_str_concat
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + .Llit_33]
  mov rsi, rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  call rt_str_concat
  mov qword ptr [rbp-1032], rax
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L106:
  .L100:
  .L94:
  .L88:
  .L86:
  jmp .L84
  .L83:
  cmp qword ptr [rbp-208], 0
  jne .L111
  .L83x:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-1064], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rsi, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_configErr
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  jmp .L112
  .L111:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-208]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_trap_case
  .L112:
  .L84:
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-40], 0
  jne .L113
  .L79x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  jmp .L114
  .L113:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L114:
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L115:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Driver_x46_CheckPolicy_x46_emptyCheckSuppression]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseComments
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_targetHas
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_targetHas:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L116:
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L117
  mov rax, 1
  jmp .L118
  .L117:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L118:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_anyLine
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_anyLine:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L119:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L120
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
  mov rax, [rbp-80]
  cmp rax, rbx
  jne .L122
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_targetHas
  jmp .L123
  .L122:
  mov rax, 0
  .L123:
  test rax, rax
  je .L124
  .L123x:
  mov rax, 1
  jmp .L125
  .L124:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L119
  .L125:
  jmp .L121
  .L120:
  cmp qword ptr [rbp-48], 0
  jne .L126
  .L120x:
  mov rax, 0
  jmp .L127
  .L126:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L127:
  .L121:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_eventSuppressedGo
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_eventSuppressedGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L128:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L129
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  cmp rax, r12
  jg .L131
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_targetHas
  test rax, rax
  je .L133
  mov rax, [rbp-96]
  jmp .L134
  .L133:
  mov rax, rbx
  .L134:
  mov rbx, rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-32], rax
  jmp .L128
  .L131:
  mov rax, rbx
  .L132:
  jmp .L130
  .L129:
  cmp qword ptr [rbp-56], 0
  jne .L135
  .L129x:
  mov rax, rbx
  jmp .L136
  .L135:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L136:
  .L130:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_eventSuppressed
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_eventSuppressed:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L137:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_eventSuppressedGo
.globl vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_checkSuppressed
vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_checkSuppressed:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L138:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  test rax, rax
  je .L139
  mov rax, 1
  jmp .L140x
  .L139:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_anyLine
  .L140:
  test rax, rax
  je .L141
  .L140x:
  mov rax, 1
  jmp .L142
  .L141:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_eventSuppressed
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression
vuna_gv_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Driver_x46_CheckPolicy_x46_parseCheckSuppression
.section .note.GNU-stack,"",@progbits
