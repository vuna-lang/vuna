.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 31
  .ascii "Base.Class.Enumerate.allValues\000"
.section .text
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues
vuna_Base_x46_Class_x46_Enumerate_x46_allValues:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L2
  .L1:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call rt_trap_case
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9411
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9411:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9420
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9420:
  push rbp
  mov rbp, rsp
  sub rsp, 3808
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-208], rdx
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov qword ptr [rbp-320], rdx
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov qword ptr [rbp-336], rdx
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov qword ptr [rbp-352], rdx
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov qword ptr [rbp-368], rdx
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov qword ptr [rbp-384], rdx
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov qword ptr [rbp-400], rdx
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov qword ptr [rbp-432], rdx
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov qword ptr [rbp-480], rdx
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov qword ptr [rbp-528], rdx
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov qword ptr [rbp-544], rdx
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov qword ptr [rbp-560], rdx
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov qword ptr [rbp-576], rdx
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov qword ptr [rbp-592], rdx
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov qword ptr [rbp-608], rdx
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov qword ptr [rbp-640], rdx
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov qword ptr [rbp-656], rdx
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov qword ptr [rbp-672], rdx
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov qword ptr [rbp-688], rdx
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov qword ptr [rbp-704], rdx
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov qword ptr [rbp-720], rdx
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov qword ptr [rbp-736], rdx
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov qword ptr [rbp-752], rdx
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 47
  mov qword ptr [rbp-768], rdx
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 48
  mov qword ptr [rbp-784], rdx
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 49
  mov qword ptr [rbp-800], rdx
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 50
  mov qword ptr [rbp-816], rdx
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 51
  mov qword ptr [rbp-832], rdx
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov qword ptr [rbp-848], rdx
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov qword ptr [rbp-864], rdx
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov qword ptr [rbp-880], rdx
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-896], rdx
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-912], rdx
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 57
  mov qword ptr [rbp-928], rdx
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 58
  mov qword ptr [rbp-944], rdx
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov qword ptr [rbp-960], rdx
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 60
  mov qword ptr [rbp-976], rdx
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov qword ptr [rbp-992], rdx
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov qword ptr [rbp-1008], rdx
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 63
  mov qword ptr [rbp-1024], rdx
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 64
  mov qword ptr [rbp-1040], rdx
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 65
  mov qword ptr [rbp-1056], rdx
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 66
  mov qword ptr [rbp-1072], rdx
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 67
  mov qword ptr [rbp-1088], rdx
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 68
  mov qword ptr [rbp-1104], rdx
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 69
  mov qword ptr [rbp-1120], rdx
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 70
  mov qword ptr [rbp-1136], rdx
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 71
  mov qword ptr [rbp-1152], rdx
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 72
  mov qword ptr [rbp-1168], rdx
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 73
  mov qword ptr [rbp-1184], rdx
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 74
  mov qword ptr [rbp-1200], rdx
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 75
  mov qword ptr [rbp-1216], rdx
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 76
  mov qword ptr [rbp-1232], rdx
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 77
  mov qword ptr [rbp-1248], rdx
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 78
  mov qword ptr [rbp-1264], rdx
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 79
  mov qword ptr [rbp-1280], rdx
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 80
  mov qword ptr [rbp-1296], rdx
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 81
  mov qword ptr [rbp-1312], rdx
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 82
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov qword ptr [rbp-1344], rdx
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 84
  mov qword ptr [rbp-1360], rdx
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 85
  mov qword ptr [rbp-1376], rdx
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 86
  mov qword ptr [rbp-1392], rdx
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 87
  mov qword ptr [rbp-1408], rdx
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 88
  mov qword ptr [rbp-1424], rdx
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 89
  mov qword ptr [rbp-1440], rdx
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 90
  mov qword ptr [rbp-1456], rdx
  call rt_alloc16
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 91
  mov qword ptr [rbp-1472], rdx
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 92
  mov qword ptr [rbp-1488], rdx
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 93
  mov qword ptr [rbp-1504], rdx
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 94
  mov qword ptr [rbp-1520], rdx
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 95
  mov qword ptr [rbp-1536], rdx
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 96
  mov qword ptr [rbp-1552], rdx
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 97
  mov qword ptr [rbp-1568], rdx
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 98
  mov qword ptr [rbp-1584], rdx
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 99
  mov qword ptr [rbp-1600], rdx
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 100
  mov qword ptr [rbp-1616], rdx
  call rt_alloc16
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 101
  mov qword ptr [rbp-1632], rdx
  call rt_alloc16
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 102
  mov qword ptr [rbp-1648], rdx
  call rt_alloc16
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 103
  mov qword ptr [rbp-1664], rdx
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 104
  mov qword ptr [rbp-1680], rdx
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 105
  mov qword ptr [rbp-1696], rdx
  call rt_alloc16
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 106
  mov qword ptr [rbp-1712], rdx
  call rt_alloc16
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 107
  mov qword ptr [rbp-1728], rdx
  call rt_alloc16
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 108
  mov qword ptr [rbp-1744], rdx
  call rt_alloc16
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 109
  mov qword ptr [rbp-1760], rdx
  call rt_alloc16
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 110
  mov qword ptr [rbp-1776], rdx
  call rt_alloc16
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 111
  mov qword ptr [rbp-1792], rdx
  call rt_alloc16
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 112
  mov qword ptr [rbp-1808], rdx
  call rt_alloc16
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 113
  mov qword ptr [rbp-1824], rdx
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 114
  mov qword ptr [rbp-1840], rdx
  call rt_alloc16
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 115
  mov qword ptr [rbp-1856], rdx
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 116
  mov qword ptr [rbp-1872], rdx
  call rt_alloc16
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 117
  mov qword ptr [rbp-1888], rdx
  call rt_alloc16
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 118
  mov qword ptr [rbp-1904], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1960], rdx
  call rt_alloc32
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1976], rdx
  call rt_alloc32
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1992], rdx
  call rt_alloc32
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2024], rdx
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2056], rdx
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2072], rdx
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2088], rdx
  call rt_alloc32
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2104], rdx
  call rt_alloc32
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2120], rdx
  call rt_alloc32
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2136], rdx
  call rt_alloc32
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2152], rdx
  call rt_alloc32
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2168], rdx
  call rt_alloc32
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2184], rdx
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2216], rdx
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2232], rdx
  call rt_alloc32
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2248], rdx
  call rt_alloc32
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2264], rdx
  call rt_alloc32
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2280], rdx
  call rt_alloc32
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2296], rdx
  call rt_alloc32
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2312], rdx
  call rt_alloc32
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2328], rdx
  call rt_alloc32
  mov qword ptr [rbp-2336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2344], rdx
  call rt_alloc32
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2360], rdx
  call rt_alloc32
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2376], rdx
  call rt_alloc32
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2392], rdx
  call rt_alloc32
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2408], rdx
  call rt_alloc32
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2424], rdx
  call rt_alloc32
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2440], rdx
  call rt_alloc32
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2456], rdx
  call rt_alloc32
  mov qword ptr [rbp-2464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2472], rdx
  call rt_alloc32
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2488], rdx
  call rt_alloc32
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2504], rdx
  call rt_alloc32
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2520], rdx
  call rt_alloc32
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2536], rdx
  call rt_alloc32
  mov qword ptr [rbp-2544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2552], rdx
  call rt_alloc32
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2568], rdx
  call rt_alloc32
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2584], rdx
  call rt_alloc32
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2600], rdx
  call rt_alloc32
  mov qword ptr [rbp-2608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2616], rdx
  call rt_alloc32
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2632], rdx
  call rt_alloc32
  mov qword ptr [rbp-2640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2648], rdx
  call rt_alloc32
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2664], rdx
  call rt_alloc32
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2680], rdx
  call rt_alloc32
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2696], rdx
  call rt_alloc32
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2712], rdx
  call rt_alloc32
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2728], rdx
  call rt_alloc32
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2744], rdx
  call rt_alloc32
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2760], rdx
  call rt_alloc32
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2776], rdx
  call rt_alloc32
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2792], rdx
  call rt_alloc32
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2808], rdx
  call rt_alloc32
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2824], rdx
  call rt_alloc32
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2840], rdx
  call rt_alloc32
  mov qword ptr [rbp-2848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2856], rdx
  call rt_alloc32
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2872], rdx
  call rt_alloc32
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2888], rdx
  call rt_alloc32
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2904], rdx
  call rt_alloc32
  mov qword ptr [rbp-2912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2920], rdx
  call rt_alloc32
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2936], rdx
  call rt_alloc32
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2952], rdx
  call rt_alloc32
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2968], rdx
  call rt_alloc32
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2984], rdx
  call rt_alloc32
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3000], rdx
  call rt_alloc32
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3016], rdx
  call rt_alloc32
  mov qword ptr [rbp-3024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3032], rdx
  call rt_alloc32
  mov qword ptr [rbp-3040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3048], rdx
  call rt_alloc32
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3064], rdx
  call rt_alloc32
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3080], rdx
  call rt_alloc32
  mov qword ptr [rbp-3088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3096], rdx
  call rt_alloc32
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3112], rdx
  call rt_alloc32
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3128], rdx
  call rt_alloc32
  mov qword ptr [rbp-3136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3144], rdx
  call rt_alloc32
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3160], rdx
  call rt_alloc32
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3176], rdx
  call rt_alloc32
  mov qword ptr [rbp-3184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3192], rdx
  call rt_alloc32
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3208], rdx
  call rt_alloc32
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3224], rdx
  call rt_alloc32
  mov qword ptr [rbp-3232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3240], rdx
  call rt_alloc32
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3256], rdx
  call rt_alloc32
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3272], rdx
  call rt_alloc32
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3288], rdx
  call rt_alloc32
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3304], rdx
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3320], rdx
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3336], rdx
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3352], rdx
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3368], rdx
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3384], rdx
  call rt_alloc32
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3400], rdx
  call rt_alloc32
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3416], rdx
  call rt_alloc32
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3432], rdx
  call rt_alloc32
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3448], rdx
  call rt_alloc32
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3464], rdx
  call rt_alloc32
  mov qword ptr [rbp-3472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3480], rdx
  call rt_alloc32
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3496], rdx
  call rt_alloc32
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3512], rdx
  call rt_alloc32
  mov qword ptr [rbp-3520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3528], rdx
  call rt_alloc32
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3544], rdx
  call rt_alloc32
  mov qword ptr [rbp-3552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3560], rdx
  call rt_alloc32
  mov qword ptr [rbp-3568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3576], rdx
  call rt_alloc32
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3592], rdx
  call rt_alloc32
  mov qword ptr [rbp-3600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3608], rdx
  call rt_alloc32
  mov qword ptr [rbp-3616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3624], rdx
  call rt_alloc32
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3640], rdx
  call rt_alloc32
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3656], rdx
  call rt_alloc32
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3672], rdx
  call rt_alloc32
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3688], rdx
  call rt_alloc32
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3704], rdx
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3720], rdx
  call rt_alloc32
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3736], rdx
  call rt_alloc32
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3752], rdx
  call rt_alloc32
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3768], rdx
  call rt_alloc32
  mov qword ptr [rbp-3776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3784], rdx
  call rt_alloc32
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3800], rdx
  call rt_alloc32
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9425
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9425:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9427
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9427:
  push rbp
  mov rbp, rsp
  sub rsp, 6496
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-208], rdx
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov qword ptr [rbp-320], rdx
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov qword ptr [rbp-336], rdx
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov qword ptr [rbp-352], rdx
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov qword ptr [rbp-368], rdx
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov qword ptr [rbp-384], rdx
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov qword ptr [rbp-400], rdx
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov qword ptr [rbp-432], rdx
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov qword ptr [rbp-480], rdx
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov qword ptr [rbp-528], rdx
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov qword ptr [rbp-544], rdx
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov qword ptr [rbp-560], rdx
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov qword ptr [rbp-576], rdx
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov qword ptr [rbp-592], rdx
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov qword ptr [rbp-608], rdx
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov qword ptr [rbp-640], rdx
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov qword ptr [rbp-656], rdx
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov qword ptr [rbp-672], rdx
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov qword ptr [rbp-688], rdx
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov qword ptr [rbp-704], rdx
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov qword ptr [rbp-720], rdx
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov qword ptr [rbp-736], rdx
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov qword ptr [rbp-752], rdx
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 47
  mov qword ptr [rbp-768], rdx
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 48
  mov qword ptr [rbp-784], rdx
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 49
  mov qword ptr [rbp-800], rdx
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 50
  mov qword ptr [rbp-816], rdx
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 51
  mov qword ptr [rbp-832], rdx
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov qword ptr [rbp-848], rdx
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov qword ptr [rbp-864], rdx
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov qword ptr [rbp-880], rdx
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov qword ptr [rbp-896], rdx
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-912], rdx
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 57
  mov qword ptr [rbp-928], rdx
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 58
  mov qword ptr [rbp-944], rdx
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov qword ptr [rbp-960], rdx
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 60
  mov qword ptr [rbp-976], rdx
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov qword ptr [rbp-992], rdx
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov qword ptr [rbp-1008], rdx
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 63
  mov qword ptr [rbp-1024], rdx
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 64
  mov qword ptr [rbp-1040], rdx
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 65
  mov qword ptr [rbp-1056], rdx
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 66
  mov qword ptr [rbp-1072], rdx
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 67
  mov qword ptr [rbp-1088], rdx
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 68
  mov qword ptr [rbp-1104], rdx
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 69
  mov qword ptr [rbp-1120], rdx
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 70
  mov qword ptr [rbp-1136], rdx
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 71
  mov qword ptr [rbp-1152], rdx
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 72
  mov qword ptr [rbp-1168], rdx
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 73
  mov qword ptr [rbp-1184], rdx
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 74
  mov qword ptr [rbp-1200], rdx
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 75
  mov qword ptr [rbp-1216], rdx
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 76
  mov qword ptr [rbp-1232], rdx
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 77
  mov qword ptr [rbp-1248], rdx
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 78
  mov qword ptr [rbp-1264], rdx
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 79
  mov qword ptr [rbp-1280], rdx
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 80
  mov qword ptr [rbp-1296], rdx
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 81
  mov qword ptr [rbp-1312], rdx
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 82
  mov qword ptr [rbp-1328], rdx
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov qword ptr [rbp-1344], rdx
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 84
  mov qword ptr [rbp-1360], rdx
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 85
  mov qword ptr [rbp-1376], rdx
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 86
  mov qword ptr [rbp-1392], rdx
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 87
  mov qword ptr [rbp-1408], rdx
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 88
  mov qword ptr [rbp-1424], rdx
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 89
  mov qword ptr [rbp-1440], rdx
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 90
  mov qword ptr [rbp-1456], rdx
  call rt_alloc16
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 91
  mov qword ptr [rbp-1472], rdx
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 92
  mov qword ptr [rbp-1488], rdx
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 93
  mov qword ptr [rbp-1504], rdx
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 94
  mov qword ptr [rbp-1520], rdx
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 95
  mov qword ptr [rbp-1536], rdx
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 96
  mov qword ptr [rbp-1552], rdx
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 97
  mov qword ptr [rbp-1568], rdx
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 98
  mov qword ptr [rbp-1584], rdx
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 99
  mov qword ptr [rbp-1600], rdx
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 100
  mov qword ptr [rbp-1616], rdx
  call rt_alloc16
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 101
  mov qword ptr [rbp-1632], rdx
  call rt_alloc16
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 102
  mov qword ptr [rbp-1648], rdx
  call rt_alloc16
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 103
  mov qword ptr [rbp-1664], rdx
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 104
  mov qword ptr [rbp-1680], rdx
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 105
  mov qword ptr [rbp-1696], rdx
  call rt_alloc16
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 106
  mov qword ptr [rbp-1712], rdx
  call rt_alloc16
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 107
  mov qword ptr [rbp-1728], rdx
  call rt_alloc16
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 108
  mov qword ptr [rbp-1744], rdx
  call rt_alloc16
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 109
  mov qword ptr [rbp-1760], rdx
  call rt_alloc16
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 110
  mov qword ptr [rbp-1776], rdx
  call rt_alloc16
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 111
  mov qword ptr [rbp-1792], rdx
  call rt_alloc16
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 112
  mov qword ptr [rbp-1808], rdx
  call rt_alloc16
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 113
  mov qword ptr [rbp-1824], rdx
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 114
  mov qword ptr [rbp-1840], rdx
  call rt_alloc16
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 115
  mov qword ptr [rbp-1856], rdx
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 116
  mov qword ptr [rbp-1872], rdx
  call rt_alloc16
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 117
  mov qword ptr [rbp-1888], rdx
  call rt_alloc16
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 118
  mov qword ptr [rbp-1904], rdx
  call rt_alloc16
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 119
  mov qword ptr [rbp-1920], rdx
  call rt_alloc16
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 120
  mov qword ptr [rbp-1936], rdx
  call rt_alloc16
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 121
  mov qword ptr [rbp-1952], rdx
  call rt_alloc16
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 122
  mov qword ptr [rbp-1968], rdx
  call rt_alloc16
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 123
  mov qword ptr [rbp-1984], rdx
  call rt_alloc16
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 124
  mov qword ptr [rbp-2000], rdx
  call rt_alloc16
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 125
  mov qword ptr [rbp-2016], rdx
  call rt_alloc16
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 126
  mov qword ptr [rbp-2032], rdx
  call rt_alloc16
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov qword ptr [rdx], 127
  mov qword ptr [rbp-2048], rdx
  call rt_alloc16
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 128
  mov qword ptr [rbp-2064], rdx
  call rt_alloc16
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 129
  mov qword ptr [rbp-2080], rdx
  call rt_alloc16
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 130
  mov qword ptr [rbp-2096], rdx
  call rt_alloc16
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 131
  mov qword ptr [rbp-2112], rdx
  call rt_alloc16
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 132
  mov qword ptr [rbp-2128], rdx
  call rt_alloc16
  mov qword ptr [rbp-2136], rax
  mov rdx, rax
  mov qword ptr [rdx], 133
  mov qword ptr [rbp-2144], rdx
  call rt_alloc16
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 134
  mov qword ptr [rbp-2160], rdx
  call rt_alloc16
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 135
  mov qword ptr [rbp-2176], rdx
  call rt_alloc16
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 136
  mov qword ptr [rbp-2192], rdx
  call rt_alloc16
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov qword ptr [rdx], 137
  mov qword ptr [rbp-2208], rdx
  call rt_alloc16
  mov qword ptr [rbp-2216], rax
  mov rdx, rax
  mov qword ptr [rdx], 138
  mov qword ptr [rbp-2224], rdx
  call rt_alloc16
  mov qword ptr [rbp-2232], rax
  mov rdx, rax
  mov qword ptr [rdx], 139
  mov qword ptr [rbp-2240], rdx
  call rt_alloc16
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 140
  mov qword ptr [rbp-2256], rdx
  call rt_alloc16
  mov qword ptr [rbp-2264], rax
  mov rdx, rax
  mov qword ptr [rdx], 141
  mov qword ptr [rbp-2272], rdx
  call rt_alloc16
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 142
  mov qword ptr [rbp-2288], rdx
  call rt_alloc16
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 143
  mov qword ptr [rbp-2304], rdx
  call rt_alloc16
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 144
  mov qword ptr [rbp-2320], rdx
  call rt_alloc16
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 145
  mov qword ptr [rbp-2336], rdx
  call rt_alloc16
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 146
  mov qword ptr [rbp-2352], rdx
  call rt_alloc16
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 147
  mov qword ptr [rbp-2368], rdx
  call rt_alloc16
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 148
  mov qword ptr [rbp-2384], rdx
  call rt_alloc16
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 149
  mov qword ptr [rbp-2400], rdx
  call rt_alloc16
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 150
  mov qword ptr [rbp-2416], rdx
  call rt_alloc16
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 151
  mov qword ptr [rbp-2432], rdx
  call rt_alloc16
  mov qword ptr [rbp-2440], rax
  mov rdx, rax
  mov qword ptr [rdx], 152
  mov qword ptr [rbp-2448], rdx
  call rt_alloc16
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 153
  mov qword ptr [rbp-2464], rdx
  call rt_alloc16
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 154
  mov qword ptr [rbp-2480], rdx
  call rt_alloc16
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 155
  mov qword ptr [rbp-2496], rdx
  call rt_alloc16
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 156
  mov qword ptr [rbp-2512], rdx
  call rt_alloc16
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 157
  mov qword ptr [rbp-2528], rdx
  call rt_alloc16
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 158
  mov qword ptr [rbp-2544], rdx
  call rt_alloc16
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 159
  mov qword ptr [rbp-2560], rdx
  call rt_alloc16
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 160
  mov qword ptr [rbp-2576], rdx
  call rt_alloc16
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 161
  mov qword ptr [rbp-2592], rdx
  call rt_alloc16
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 162
  mov qword ptr [rbp-2608], rdx
  call rt_alloc16
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 163
  mov qword ptr [rbp-2624], rdx
  call rt_alloc16
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 164
  mov qword ptr [rbp-2640], rdx
  call rt_alloc16
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 165
  mov qword ptr [rbp-2656], rdx
  call rt_alloc16
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov qword ptr [rdx], 166
  mov qword ptr [rbp-2672], rdx
  call rt_alloc16
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rdx], 167
  mov qword ptr [rbp-2688], rdx
  call rt_alloc16
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov qword ptr [rdx], 168
  mov qword ptr [rbp-2704], rdx
  call rt_alloc16
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 169
  mov qword ptr [rbp-2720], rdx
  call rt_alloc16
  mov qword ptr [rbp-2728], rax
  mov rdx, rax
  mov qword ptr [rdx], 170
  mov qword ptr [rbp-2736], rdx
  call rt_alloc16
  mov qword ptr [rbp-2744], rax
  mov rdx, rax
  mov qword ptr [rdx], 171
  mov qword ptr [rbp-2752], rdx
  call rt_alloc16
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 172
  mov qword ptr [rbp-2768], rdx
  call rt_alloc16
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 173
  mov qword ptr [rbp-2784], rdx
  call rt_alloc16
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov qword ptr [rdx], 174
  mov qword ptr [rbp-2800], rdx
  call rt_alloc16
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 175
  mov qword ptr [rbp-2816], rdx
  call rt_alloc16
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 176
  mov qword ptr [rbp-2832], rdx
  call rt_alloc16
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 177
  mov qword ptr [rbp-2848], rdx
  call rt_alloc16
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 178
  mov qword ptr [rbp-2864], rdx
  call rt_alloc16
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 179
  mov qword ptr [rbp-2880], rdx
  call rt_alloc16
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 180
  mov qword ptr [rbp-2896], rdx
  call rt_alloc16
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 181
  mov qword ptr [rbp-2912], rdx
  call rt_alloc16
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 182
  mov qword ptr [rbp-2928], rdx
  call rt_alloc16
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 183
  mov qword ptr [rbp-2944], rdx
  call rt_alloc16
  mov qword ptr [rbp-2952], rax
  mov rdx, rax
  mov qword ptr [rdx], 184
  mov qword ptr [rbp-2960], rdx
  call rt_alloc16
  mov qword ptr [rbp-2968], rax
  mov rdx, rax
  mov qword ptr [rdx], 185
  mov qword ptr [rbp-2976], rdx
  call rt_alloc16
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rdx], 186
  mov qword ptr [rbp-2992], rdx
  call rt_alloc16
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov qword ptr [rdx], 187
  mov qword ptr [rbp-3008], rdx
  call rt_alloc16
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 188
  mov qword ptr [rbp-3024], rdx
  call rt_alloc16
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 189
  mov qword ptr [rbp-3040], rdx
  call rt_alloc16
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov qword ptr [rdx], 190
  mov qword ptr [rbp-3056], rdx
  call rt_alloc16
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rdx], 191
  mov qword ptr [rbp-3072], rdx
  call rt_alloc16
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 192
  mov qword ptr [rbp-3088], rdx
  call rt_alloc16
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 193
  mov qword ptr [rbp-3104], rdx
  call rt_alloc16
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 194
  mov qword ptr [rbp-3120], rdx
  call rt_alloc16
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 195
  mov qword ptr [rbp-3136], rdx
  call rt_alloc16
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 196
  mov qword ptr [rbp-3152], rdx
  call rt_alloc16
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 197
  mov qword ptr [rbp-3168], rdx
  call rt_alloc16
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 198
  mov qword ptr [rbp-3184], rdx
  call rt_alloc16
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 199
  mov qword ptr [rbp-3200], rdx
  call rt_alloc16
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 200
  mov qword ptr [rbp-3216], rdx
  call rt_alloc16
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 201
  mov qword ptr [rbp-3232], rdx
  call rt_alloc16
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 202
  mov qword ptr [rbp-3248], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3256], rax
  call rt_alloc32
  mov qword ptr [rbp-3264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3272], rdx
  call rt_alloc32
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3288], rdx
  call rt_alloc32
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3304], rdx
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3320], rdx
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3336], rdx
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3352], rdx
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3368], rdx
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3384], rdx
  call rt_alloc32
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3400], rdx
  call rt_alloc32
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3416], rdx
  call rt_alloc32
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3432], rdx
  call rt_alloc32
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3448], rdx
  call rt_alloc32
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3464], rdx
  call rt_alloc32
  mov qword ptr [rbp-3472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3480], rdx
  call rt_alloc32
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3496], rdx
  call rt_alloc32
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3512], rdx
  call rt_alloc32
  mov qword ptr [rbp-3520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3528], rdx
  call rt_alloc32
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3544], rdx
  call rt_alloc32
  mov qword ptr [rbp-3552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3560], rdx
  call rt_alloc32
  mov qword ptr [rbp-3568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3576], rdx
  call rt_alloc32
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3592], rdx
  call rt_alloc32
  mov qword ptr [rbp-3600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3608], rdx
  call rt_alloc32
  mov qword ptr [rbp-3616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3624], rdx
  call rt_alloc32
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3640], rdx
  call rt_alloc32
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3656], rdx
  call rt_alloc32
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3672], rdx
  call rt_alloc32
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3688], rdx
  call rt_alloc32
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3704], rdx
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3720], rdx
  call rt_alloc32
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3736], rdx
  call rt_alloc32
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3752], rdx
  call rt_alloc32
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3768], rdx
  call rt_alloc32
  mov qword ptr [rbp-3776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3784], rdx
  call rt_alloc32
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3800], rdx
  call rt_alloc32
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3816], rdx
  call rt_alloc32
  mov qword ptr [rbp-3824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3832], rdx
  call rt_alloc32
  mov qword ptr [rbp-3840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3848], rdx
  call rt_alloc32
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3864], rdx
  call rt_alloc32
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3880], rdx
  call rt_alloc32
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3896], rdx
  call rt_alloc32
  mov qword ptr [rbp-3904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3912], rdx
  call rt_alloc32
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3928], rdx
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3944], rdx
  call rt_alloc32
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3960], rdx
  call rt_alloc32
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3976], rdx
  call rt_alloc32
  mov qword ptr [rbp-3984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3992], rdx
  call rt_alloc32
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4008], rdx
  call rt_alloc32
  mov qword ptr [rbp-4016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4024], rdx
  call rt_alloc32
  mov qword ptr [rbp-4032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4040], rdx
  call rt_alloc32
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4056], rdx
  call rt_alloc32
  mov qword ptr [rbp-4064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4072], rdx
  call rt_alloc32
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4088], rdx
  call rt_alloc32
  mov qword ptr [rbp-4096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4104], rdx
  call rt_alloc32
  mov qword ptr [rbp-4112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4120], rdx
  call rt_alloc32
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4136], rdx
  call rt_alloc32
  mov qword ptr [rbp-4144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4152], rdx
  call rt_alloc32
  mov qword ptr [rbp-4160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4168], rdx
  call rt_alloc32
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4184], rdx
  call rt_alloc32
  mov qword ptr [rbp-4192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4200], rdx
  call rt_alloc32
  mov qword ptr [rbp-4208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4216], rdx
  call rt_alloc32
  mov qword ptr [rbp-4224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4232], rdx
  call rt_alloc32
  mov qword ptr [rbp-4240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4248], rdx
  call rt_alloc32
  mov qword ptr [rbp-4256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4264], rdx
  call rt_alloc32
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4280], rdx
  call rt_alloc32
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4296], rdx
  call rt_alloc32
  mov qword ptr [rbp-4304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4312], rdx
  call rt_alloc32
  mov qword ptr [rbp-4320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4328], rdx
  call rt_alloc32
  mov qword ptr [rbp-4336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4344], rdx
  call rt_alloc32
  mov qword ptr [rbp-4352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4360], rdx
  call rt_alloc32
  mov qword ptr [rbp-4368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4376], rdx
  call rt_alloc32
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4392], rdx
  call rt_alloc32
  mov qword ptr [rbp-4400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4408], rdx
  call rt_alloc32
  mov qword ptr [rbp-4416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4424], rdx
  call rt_alloc32
  mov qword ptr [rbp-4432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4440], rdx
  call rt_alloc32
  mov qword ptr [rbp-4448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4456], rdx
  call rt_alloc32
  mov qword ptr [rbp-4464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4472], rdx
  call rt_alloc32
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4488], rdx
  call rt_alloc32
  mov qword ptr [rbp-4496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4504], rdx
  call rt_alloc32
  mov qword ptr [rbp-4512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4520], rdx
  call rt_alloc32
  mov qword ptr [rbp-4528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4536], rdx
  call rt_alloc32
  mov qword ptr [rbp-4544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4552], rdx
  call rt_alloc32
  mov qword ptr [rbp-4560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4568], rdx
  call rt_alloc32
  mov qword ptr [rbp-4576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4584], rdx
  call rt_alloc32
  mov qword ptr [rbp-4592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4600], rdx
  call rt_alloc32
  mov qword ptr [rbp-4608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4616], rdx
  call rt_alloc32
  mov qword ptr [rbp-4624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4632], rdx
  call rt_alloc32
  mov qword ptr [rbp-4640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4648], rdx
  call rt_alloc32
  mov qword ptr [rbp-4656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4664], rdx
  call rt_alloc32
  mov qword ptr [rbp-4672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4680], rdx
  call rt_alloc32
  mov qword ptr [rbp-4688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4696], rdx
  call rt_alloc32
  mov qword ptr [rbp-4704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4712], rdx
  call rt_alloc32
  mov qword ptr [rbp-4720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4728], rdx
  call rt_alloc32
  mov qword ptr [rbp-4736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4744], rdx
  call rt_alloc32
  mov qword ptr [rbp-4752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4760], rdx
  call rt_alloc32
  mov qword ptr [rbp-4768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4776], rdx
  call rt_alloc32
  mov qword ptr [rbp-4784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4792], rdx
  call rt_alloc32
  mov qword ptr [rbp-4800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4808], rdx
  call rt_alloc32
  mov qword ptr [rbp-4816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4824], rdx
  call rt_alloc32
  mov qword ptr [rbp-4832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4840], rdx
  call rt_alloc32
  mov qword ptr [rbp-4848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4856], rdx
  call rt_alloc32
  mov qword ptr [rbp-4864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4872], rdx
  call rt_alloc32
  mov qword ptr [rbp-4880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4888], rdx
  call rt_alloc32
  mov qword ptr [rbp-4896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4904], rdx
  call rt_alloc32
  mov qword ptr [rbp-4912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4920], rdx
  call rt_alloc32
  mov qword ptr [rbp-4928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4936], rdx
  call rt_alloc32
  mov qword ptr [rbp-4944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4952], rdx
  call rt_alloc32
  mov qword ptr [rbp-4960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4968], rdx
  call rt_alloc32
  mov qword ptr [rbp-4976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-4984], rdx
  call rt_alloc32
  mov qword ptr [rbp-4992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5000], rdx
  call rt_alloc32
  mov qword ptr [rbp-5008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5016], rdx
  call rt_alloc32
  mov qword ptr [rbp-5024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5032], rdx
  call rt_alloc32
  mov qword ptr [rbp-5040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5048], rdx
  call rt_alloc32
  mov qword ptr [rbp-5056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5064], rdx
  call rt_alloc32
  mov qword ptr [rbp-5072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5080], rdx
  call rt_alloc32
  mov qword ptr [rbp-5088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5096], rdx
  call rt_alloc32
  mov qword ptr [rbp-5104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5112], rdx
  call rt_alloc32
  mov qword ptr [rbp-5120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5128], rdx
  call rt_alloc32
  mov qword ptr [rbp-5136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5144], rdx
  call rt_alloc32
  mov qword ptr [rbp-5152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5160], rdx
  call rt_alloc32
  mov qword ptr [rbp-5168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5176], rdx
  call rt_alloc32
  mov qword ptr [rbp-5184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5192], rdx
  call rt_alloc32
  mov qword ptr [rbp-5200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5208], rdx
  call rt_alloc32
  mov qword ptr [rbp-5216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5224], rdx
  call rt_alloc32
  mov qword ptr [rbp-5232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5240], rdx
  call rt_alloc32
  mov qword ptr [rbp-5248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5256], rdx
  call rt_alloc32
  mov qword ptr [rbp-5264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5272], rdx
  call rt_alloc32
  mov qword ptr [rbp-5280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5288], rdx
  call rt_alloc32
  mov qword ptr [rbp-5296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5304], rdx
  call rt_alloc32
  mov qword ptr [rbp-5312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5320], rdx
  call rt_alloc32
  mov qword ptr [rbp-5328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5336], rdx
  call rt_alloc32
  mov qword ptr [rbp-5344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5352], rdx
  call rt_alloc32
  mov qword ptr [rbp-5360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5368], rdx
  call rt_alloc32
  mov qword ptr [rbp-5376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5384], rdx
  call rt_alloc32
  mov qword ptr [rbp-5392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5400], rdx
  call rt_alloc32
  mov qword ptr [rbp-5408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5416], rdx
  call rt_alloc32
  mov qword ptr [rbp-5424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5432], rdx
  call rt_alloc32
  mov qword ptr [rbp-5440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5448], rdx
  call rt_alloc32
  mov qword ptr [rbp-5456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5464], rdx
  call rt_alloc32
  mov qword ptr [rbp-5472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5480], rdx
  call rt_alloc32
  mov qword ptr [rbp-5488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5496], rdx
  call rt_alloc32
  mov qword ptr [rbp-5504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5512], rdx
  call rt_alloc32
  mov qword ptr [rbp-5520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5528], rdx
  call rt_alloc32
  mov qword ptr [rbp-5536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5544], rdx
  call rt_alloc32
  mov qword ptr [rbp-5552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5560], rdx
  call rt_alloc32
  mov qword ptr [rbp-5568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5576], rdx
  call rt_alloc32
  mov qword ptr [rbp-5584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5592], rdx
  call rt_alloc32
  mov qword ptr [rbp-5600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5608], rdx
  call rt_alloc32
  mov qword ptr [rbp-5616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5624], rdx
  call rt_alloc32
  mov qword ptr [rbp-5632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5640], rdx
  call rt_alloc32
  mov qword ptr [rbp-5648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5656], rdx
  call rt_alloc32
  mov qword ptr [rbp-5664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5672], rdx
  call rt_alloc32
  mov qword ptr [rbp-5680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5688], rdx
  call rt_alloc32
  mov qword ptr [rbp-5696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5704], rdx
  call rt_alloc32
  mov qword ptr [rbp-5712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5720], rdx
  call rt_alloc32
  mov qword ptr [rbp-5728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5736], rdx
  call rt_alloc32
  mov qword ptr [rbp-5744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5752], rdx
  call rt_alloc32
  mov qword ptr [rbp-5760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5768], rdx
  call rt_alloc32
  mov qword ptr [rbp-5776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5784], rdx
  call rt_alloc32
  mov qword ptr [rbp-5792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5800], rdx
  call rt_alloc32
  mov qword ptr [rbp-5808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5816], rdx
  call rt_alloc32
  mov qword ptr [rbp-5824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5832], rdx
  call rt_alloc32
  mov qword ptr [rbp-5840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5848], rdx
  call rt_alloc32
  mov qword ptr [rbp-5856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5864], rdx
  call rt_alloc32
  mov qword ptr [rbp-5872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5880], rdx
  call rt_alloc32
  mov qword ptr [rbp-5888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5896], rdx
  call rt_alloc32
  mov qword ptr [rbp-5904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5912], rdx
  call rt_alloc32
  mov qword ptr [rbp-5920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5928], rdx
  call rt_alloc32
  mov qword ptr [rbp-5936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5944], rdx
  call rt_alloc32
  mov qword ptr [rbp-5952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5960], rdx
  call rt_alloc32
  mov qword ptr [rbp-5968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5976], rdx
  call rt_alloc32
  mov qword ptr [rbp-5984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-5992], rdx
  call rt_alloc32
  mov qword ptr [rbp-6000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-5992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6008], rdx
  call rt_alloc32
  mov qword ptr [rbp-6016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6024], rdx
  call rt_alloc32
  mov qword ptr [rbp-6032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6040], rdx
  call rt_alloc32
  mov qword ptr [rbp-6048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6056], rdx
  call rt_alloc32
  mov qword ptr [rbp-6064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6072], rdx
  call rt_alloc32
  mov qword ptr [rbp-6080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6088], rdx
  call rt_alloc32
  mov qword ptr [rbp-6096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6104], rdx
  call rt_alloc32
  mov qword ptr [rbp-6112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6120], rdx
  call rt_alloc32
  mov qword ptr [rbp-6128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6136], rdx
  call rt_alloc32
  mov qword ptr [rbp-6144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6152], rdx
  call rt_alloc32
  mov qword ptr [rbp-6160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6168], rdx
  call rt_alloc32
  mov qword ptr [rbp-6176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6184], rdx
  call rt_alloc32
  mov qword ptr [rbp-6192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6200], rdx
  call rt_alloc32
  mov qword ptr [rbp-6208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6216], rdx
  call rt_alloc32
  mov qword ptr [rbp-6224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6232], rdx
  call rt_alloc32
  mov qword ptr [rbp-6240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6248], rdx
  call rt_alloc32
  mov qword ptr [rbp-6256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6264], rdx
  call rt_alloc32
  mov qword ptr [rbp-6272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6280], rdx
  call rt_alloc32
  mov qword ptr [rbp-6288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6296], rdx
  call rt_alloc32
  mov qword ptr [rbp-6304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6312], rdx
  call rt_alloc32
  mov qword ptr [rbp-6320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6328], rdx
  call rt_alloc32
  mov qword ptr [rbp-6336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6344], rdx
  call rt_alloc32
  mov qword ptr [rbp-6352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6360], rdx
  call rt_alloc32
  mov qword ptr [rbp-6368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6376], rdx
  call rt_alloc32
  mov qword ptr [rbp-6384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6392], rdx
  call rt_alloc32
  mov qword ptr [rbp-6400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6408], rdx
  call rt_alloc32
  mov qword ptr [rbp-6416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6424], rdx
  call rt_alloc32
  mov qword ptr [rbp-6432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6440], rdx
  call rt_alloc32
  mov qword ptr [rbp-6448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6456], rdx
  call rt_alloc32
  mov qword ptr [rbp-6464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6472], rdx
  call rt_alloc32
  mov qword ptr [rbp-6480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-6488], rdx
  call rt_alloc32
  mov qword ptr [rbp-6496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-6488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9428
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9428:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9436
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9436:
  push rbp
  mov rbp, rsp
  sub rsp, 1312
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-208], rdx
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov qword ptr [rbp-320], rdx
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov qword ptr [rbp-336], rdx
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov qword ptr [rbp-352], rdx
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov qword ptr [rbp-368], rdx
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov qword ptr [rbp-384], rdx
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov qword ptr [rbp-400], rdx
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov qword ptr [rbp-432], rdx
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov qword ptr [rbp-480], rdx
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov qword ptr [rbp-528], rdx
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov qword ptr [rbp-544], rdx
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov qword ptr [rbp-560], rdx
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov qword ptr [rbp-576], rdx
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov qword ptr [rbp-592], rdx
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov qword ptr [rbp-608], rdx
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov qword ptr [rbp-640], rdx
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov qword ptr [rbp-656], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-744], rdx
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9438
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9438:
  push rbp
  mov rbp, rsp
  sub rsp, 1472
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-208], rdx
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov qword ptr [rbp-320], rdx
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov qword ptr [rbp-336], rdx
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov qword ptr [rbp-352], rdx
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov qword ptr [rbp-368], rdx
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov qword ptr [rbp-384], rdx
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov qword ptr [rbp-400], rdx
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov qword ptr [rbp-432], rdx
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov qword ptr [rbp-448], rdx
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov qword ptr [rbp-464], rdx
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov qword ptr [rbp-480], rdx
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov qword ptr [rbp-496], rdx
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov qword ptr [rbp-512], rdx
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov qword ptr [rbp-528], rdx
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov qword ptr [rbp-544], rdx
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov qword ptr [rbp-560], rdx
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov qword ptr [rbp-576], rdx
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov qword ptr [rbp-592], rdx
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov qword ptr [rbp-608], rdx
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov qword ptr [rbp-624], rdx
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov qword ptr [rbp-640], rdx
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov qword ptr [rbp-656], rdx
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov qword ptr [rbp-672], rdx
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov qword ptr [rbp-688], rdx
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov qword ptr [rbp-704], rdx
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov qword ptr [rbp-720], rdx
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov qword ptr [rbp-736], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1352], rdx
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1448], rdx
  call rt_alloc32
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1464], rdx
  call rt_alloc32
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9441
vuna_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9441:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
