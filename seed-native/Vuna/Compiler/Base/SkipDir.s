.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 6
  .ascii "corpus"
.Llit_1:
  .quad 6
  .ascii "result"
.Llit_2:
  .quad 4
  .ascii "seed"
.Llit_3:
  .quad 8
  .ascii "_scratch"
.Llit_4:
  .quad 12
  .ascii ".dsh-plugins"
.Llit_5:
  .quad 7
  .ascii ".vscode"
.Llit_6:
  .quad 12
  .ascii "node_modules"
.Llit_7:
  .quad 7
  .ascii ".direnv"
.Llit_8:
  .quad 11
  .ascii ".vuna-build"
.Llit_9:
  .quad 5
  .ascii ".vuna"
.Llit_10:
  .quad 7
  .ascii ".output"
.Llit_11:
  .quad 6
  .ascii ".local"
.Llit_12:
  .quad 4
  .ascii ".git"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirName
vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 12
  jne .L1
  lea rax, [rip + .Llit_0]
  jmp .L2
  .L1:
  cmp rbx, 11
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  cmp rbx, 10
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  jmp .L6
  .L5:
  cmp rbx, 9
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_3]
  jmp .L8
  .L7:
  cmp rbx, 8
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_4]
  jmp .L10
  .L9:
  cmp rbx, 7
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_5]
  jmp .L12
  .L11:
  cmp rbx, 6
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_6]
  jmp .L14
  .L13:
  cmp rbx, 5
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_7]
  jmp .L16
  .L15:
  cmp rbx, 4
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_8]
  jmp .L18
  .L17:
  cmp rbx, 3
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_9]
  jmp .L20
  .L19:
  cmp rbx, 2
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_10]
  jmp .L22
  .L21:
  cmp rbx, 1
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_11]
  jmp .L24
  .L23:
  test rbx, rbx
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_12]
  jmp .L26
  .L25:
  call rt_trap_impossible
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirRoles
vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirRoles:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1488
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 12
  jne .L28
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L29
  .L28:
  cmp rbx, 11
  jne .L30
  .L28x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-136], rdx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-168], rdx
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L31
  .L30:
  cmp rbx, 10
  jne .L32
  .L30x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L33
  .L32:
  cmp rbx, 9
  jne .L34
  .L32x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-360], rdx
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-376], rdx
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-392], rdx
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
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
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L35
  .L34:
  cmp rbx, 8
  jne .L36
  .L34x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-528], rdx
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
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
  mov rax, [rbp-512]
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
  mov rax, [rbp-496]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L37
  .L36:
  cmp rbx, 7
  jne .L38
  .L36x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-600], rdx
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-616], rdx
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-632], rdx
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 6
  jne .L40
  .L38x:
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-704], rdx
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-720], rdx
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-736], rdx
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-752], rdx
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-800], rdx
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 5
  jne .L42
  .L40x:
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-840], rdx
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-856], rdx
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-872], rdx
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-888], rdx
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 4
  jne .L44
  .L42x:
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-976], rdx
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 3
  jne .L46
  .L44x:
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1016], rdx
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1032], rdx
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1048], rdx
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1064], rdx
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 2
  jne .L48
  .L46x:
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1152], rdx
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1168], rdx
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1184], rdx
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1232], rdx
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L49
  .L48:
  cmp rbx, 1
  jne .L50
  .L48x:
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1256], rdx
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1272], rdx
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1288], rdx
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1304], rdx
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L51
  .L50:
  test rbx, rbx
  jne .L52
  .L50x:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1360], rdx
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1376], rdx
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1392], rdx
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1408], rdx
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1424], rdx
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1376]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L53
  .L52:
  call rt_trap_impossible
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirInGo
vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirInGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L54:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L55
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L57
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirRoles
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_mem
  jmp .L58
  .L57:
  mov rax, 0
  .L58:
  test rax, rax
  je .L59
  .L58x:
  mov rax, 1
  jmp .L60
  .L59:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L54
  .L60:
  jmp .L56
  .L55:
  cmp qword ptr [rbp-48], 0
  jne .L61
  .L55x:
  mov rax, 0
  jmp .L62
  .L61:
  call rt_trap_impossible
  .L62:
  .L56:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirIn
vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirIn:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipDir]
  call vuna_Base_x46_Class_x46_Enumerate_x46_allValues
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_SkipDir_x46_skipDirInGo
.section .note.GNU-stack,"",@progbits
