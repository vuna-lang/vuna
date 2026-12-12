.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 42
  .ascii "Vunac.Base.ErrorCatalog.LexParse.psCodeOf\000"
.Llit_1:
  .quad 44
  .ascii "Vunac.Base.ErrorCatalog.LexParse.psTemplate\000"
.Llit_2:
  .quad 37
  .ascii "tuple has too many elements (max <0>)"
.Llit_3:
  .quad 66
  .ascii "clause of <0> is shadowed by an earlier clause and can never match"
.Llit_4:
  .quad 63
  .ascii "definition <0> has no parameters, so only one clause is allowed"
.Llit_5:
  .quad 93
  .ascii "clauses of <0> must be contiguous (no other declaration, signature or fixity line in between)"
.Llit_6:
  .quad 43
  .ascii "binding signature for <0> has no definition"
.Llit_7:
  .quad 72
  .ascii "binding <0> has more than one clause (a signature can annotate only one)"
.Llit_8:
  .quad 35
  .ascii "duplicate binding signature for <0>"
.Llit_9:
  .quad 53
  .ascii "binding signature for <0> must come before its clause"
.Llit_10:
  .quad 12
  .ascii "expected <0>"
.Llit_11:
  .quad 36
  .ascii "expected a declaration at column <0>"
.Llit_12:
  .quad 95
  .ascii "all handle operation clauses must use the same continuation binder name (expected <0>, got <1>)"
.Llit_13:
  .quad 58
  .ascii "handle return clause must be first and appear at most once"
.Llit_14:
  .quad 55
  .ascii "handle block must contain at least one operation clause"
.Llit_15:
  .quad 36
  .ascii "handle clause is not indented enough"
.Llit_16:
  .quad 89
  .ascii "handle operation clause must be a constructor pattern followed by the continuation binder"
.Llit_17:
  .quad 116
  .ascii "class constraints are not supported here (only on top-level / where / let signatures, class methods and class heads)"
.Llit_18:
  .quad 36
  .ascii "fixity level must be between 0 and 9"
.Llit_19:
  .quad 29
  .ascii "expected a fixity level (0-9)"
.Llit_20:
  .quad 51
  .ascii "unexpected indentation in a let/where binding block"
.Llit_21:
  .quad 37
  .ascii "unexpected indentation in class block"
.Llit_22:
  .quad 38
  .ascii "unexpected indentation in record block"
.Llit_23:
  .quad 40
  .ascii "unexpected indentation in instance block"
.Llit_24:
  .quad 34
  .ascii "unexpected indentation in do block"
.Llit_25:
  .quad 36
  .ascii "unexpected indentation in data block"
.Llit_26:
  .quad 45
  .ascii "unexpected indentation after case alternative"
.Llit_27:
  .quad 23
  .ascii "unexpected end of input"
.Llit_28:
  .quad 42
  .ascii "pi binder name must be a simple identifier"
.Llit_29:
  .quad 34
  .ascii "let binding is not indented enough"
.Llit_30:
  .quad 33
  .ascii "expression is not indented enough"
.Llit_31:
  .quad 49
  .ascii "string interpolation is not supported in patterns"
.Llit_32:
  .quad 54
  .ascii "string interpolation ${...} must contain an expression"
.Llit_33:
  .quad 82
  .ascii "pattern binds the same name more than once (non-linear patterns are not supported)"
.Llit_34:
  .quad 32
  .ascii "expected a top-level declaration"
.Llit_35:
  .quad 31
  .ascii "expected a record field pattern"
.Llit_36:
  .quad 18
  .ascii "expected a pattern"
.Llit_37:
  .quad 22
  .ascii "expected a let binding"
.Llit_38:
  .quad 27
  .ascii "expected an instance method"
.Llit_39:
  .quad 22
  .ascii "expected an identifier"
.Llit_40:
  .quad 22
  .ascii "expected an expression"
.Llit_41:
  .quad 23
  .ascii "expected an export item"
.Llit_42:
  .quad 26
  .ascii "expected end of expression"
.Llit_43:
  .quad 21
  .ascii "expected end of input"
.Llit_44:
  .quad 35
  .ascii "expected a comma or closing bracket"
.Llit_45:
  .quad 41
  .ascii "do block statement is not indented enough"
.Llit_46:
  .quad 44
  .ascii "do block must contain at least one statement"
.Llit_47:
  .quad 36
  .ascii "do block must end with an expression"
.Llit_48:
  .quad 40
  .ascii "case expression must have an alternative"
.Llit_49:
  .quad 39
  .ascii "case alternative is not indented enough"
.Llit_50:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.LexParse.psDesc\000"
.Llit_51:
  .quad 24
  .ascii "\345\205\203\347\273\204\345\205\203\347\264\240\350\266\205\350\277\207\344\270\212\351\231\220"
.Llit_52:
  .quad 36
  .ascii "\345\255\220\345\217\245\350\242\253\345\211\215\351\235\242\347\232\204\345\255\220\345\217\245\345\256\214\345\205\250\350\246\206\347\233\226"
.Llit_53:
  .quad 33
  .ascii "\351\233\266\345\217\202\345\256\232\344\271\211\345\217\252\350\203\275\346\234\211\344\270\200\346\235\241\345\255\220\345\217\245"
.Llit_54:
  .quad 81
  .ascii "\351\241\266\345\261\202\345\220\214\345\220\215\345\255\220\345\217\245\345\277\205\351\241\273\350\277\236\347\273\255\357\274\210\344\270\255\351\227\264\344\270\215\350\203\275\346\234\211\345\210\253\347\232\204\345\243\260\346\230\216 / \347\255\276\345\220\215 / fixity\357\274\211"
.Llit_55:
  .quad 30
  .ascii "\346\234\237\346\234\233\346\214\207\345\256\232\347\254\246\345\217\267\346\210\226\345\205\263\351\224\256\345\255\227"
.Llit_56:
  .quad 33
  .ascii "\346\234\237\346\234\233\345\234\250\350\257\245\345\210\227\345\207\272\347\216\260\344\270\200\344\270\252\345\243\260\346\230\216"
.Llit_57:
  .quad 27
  .ascii "\347\273\221\345\256\232\347\255\276\345\220\215\346\227\240\345\257\271\345\272\224\345\256\232\344\271\211"
.Llit_58:
  .quad 48
  .ascii "\347\273\221\345\256\232\346\234\211\345\244\232\344\270\252\345\255\220\345\217\245\357\274\214\347\255\276\345\220\215\345\217\252\350\203\275\346\240\207\346\263\250\344\270\200\344\270\252"
.Llit_59:
  .quad 21
  .ascii "\351\207\215\345\244\215\347\232\204\347\273\221\345\256\232\347\255\276\345\220\215"
.Llit_60:
  .quad 42
  .ascii "\347\273\221\345\256\232\347\255\276\345\220\215\345\277\205\351\241\273\345\206\231\345\234\250\345\257\271\345\272\224\345\255\220\345\217\245\344\271\213\345\211\215"
.Llit_61:
  .quad 52
  .ascii "handle \345\220\204\346\223\215\344\275\234\345\255\220\345\217\245\347\232\204\347\273\255\345\273\266\347\273\221\345\256\232\345\220\215\345\277\205\351\241\273\344\270\200\350\207\264"
.Llit_62:
  .quad 53
  .ascii "handle return \345\255\220\345\217\245\345\277\205\351\241\273\345\234\250\346\234\200\345\211\215\344\270\224\345\217\252\345\207\272\347\216\260\344\270\200\346\254\241"
.Llit_63:
  .quad 40
  .ascii "handle \345\235\227\350\207\263\345\260\221\351\234\200\350\246\201\344\270\200\344\270\252\346\223\215\344\275\234\345\255\220\345\217\245"
.Llit_64:
  .quad 25
  .ascii "handle \345\255\220\345\217\245\347\274\251\350\277\233\344\270\215\350\266\263"
.Llit_65:
  .quad 61
  .ascii "handle \346\223\215\344\275\234\345\255\220\345\217\245\345\277\205\351\241\273\346\230\257\346\236\204\351\200\240\345\255\220\346\250\241\345\274\217\345\220\216\346\216\245\347\273\255\345\273\266\347\273\221\345\256\232"
.Llit_66:
  .quad 82
  .ascii "class \347\272\246\346\235\237\345\217\252\346\224\257\346\214\201\345\234\250\351\241\266\345\261\202 / where / let \347\255\276\345\220\215\343\200\201class \346\226\271\346\263\225\344\270\216 class \345\244\264\344\270\212"
.Llit_67:
  .quad 40
  .ascii "fixity \344\274\230\345\205\210\347\272\247\345\277\205\351\241\273\345\234\250 0 \345\210\260 9 \344\271\213\351\227\264"
.Llit_68:
  .quad 28
  .ascii "fixity \345\243\260\346\230\216\347\274\272\345\260\221\344\274\230\345\205\210\347\272\247"
.Llit_69:
  .quad 40
  .ascii "let/where \347\273\221\345\256\232\345\235\227\345\206\205\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_70:
  .quad 30
  .ascii "class \345\235\227\345\206\205\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_71:
  .quad 31
  .ascii "record \345\235\227\345\206\205\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_72:
  .quad 33
  .ascii "instance \345\235\227\345\206\205\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_73:
  .quad 27
  .ascii "do \345\235\227\345\206\205\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_74:
  .quad 29
  .ascii "data \345\235\227\345\206\205\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_75:
  .quad 32
  .ascii "case \345\210\206\346\224\257\345\220\216\345\207\272\347\216\260\346\204\217\345\244\226\347\274\251\350\277\233"
.Llit_76:
  .quad 18
  .ascii "\350\276\223\345\205\245\346\204\217\345\244\226\347\273\223\346\235\237"
.Llit_77:
  .quad 36
  .ascii "pi \347\273\221\345\256\232\345\220\215\345\277\205\351\241\273\346\230\257\347\256\200\345\215\225\346\240\207\350\257\206\347\254\246"
.Llit_78:
  .quad 22
  .ascii "let \347\273\221\345\256\232\347\274\251\350\277\233\344\270\215\350\266\263"
.Llit_79:
  .quad 21
  .ascii "\350\241\250\350\276\276\345\274\217\347\274\251\350\277\233\344\270\215\350\266\263"
.Llit_80:
  .quad 33
  .ascii "\346\250\241\345\274\217\351\207\214\344\270\215\346\224\257\346\214\201\345\255\227\347\254\246\344\270\262\346\217\222\345\200\274"
.Llit_81:
  .quad 24
  .ascii "\346\217\222\345\200\274\346\264\236\347\274\272\345\260\221\350\241\250\350\276\276\345\274\217"
.Llit_82:
  .quad 54
  .ascii "\346\250\241\345\274\217\345\206\205\351\207\215\345\244\215\347\273\221\345\256\232\345\220\214\345\220\215\357\274\210\344\270\215\346\224\257\346\214\201\351\235\236\347\272\277\346\200\247\346\240\274\357\274\211"
.Llit_83:
  .quad 18
  .ascii "\346\234\237\346\234\233\351\241\266\345\261\202\345\243\260\346\230\216"
.Llit_84:
  .quad 26
  .ascii "\346\234\237\346\234\233 record \345\255\227\346\256\265\346\250\241\345\274\217"
.Llit_85:
  .quad 12
  .ascii "\346\234\237\346\234\233\346\250\241\345\274\217"
.Llit_86:
  .quad 17
  .ascii "\346\234\237\346\234\233 let \347\273\221\345\256\232"
.Llit_87:
  .quad 22
  .ascii "\346\234\237\346\234\233 instance \346\226\271\346\263\225"
.Llit_88:
  .quad 15
  .ascii "\346\234\237\346\234\233\346\240\207\350\257\206\347\254\246"
.Llit_89:
  .quad 15
  .ascii "\346\234\237\346\234\233\350\241\250\350\276\276\345\274\217"
.Llit_90:
  .quad 15
  .ascii "\346\234\237\346\234\233\345\257\274\345\207\272\351\241\271"
.Llit_91:
  .quad 27
  .ascii "\350\241\250\350\276\276\345\274\217\345\220\216\346\234\211\345\244\232\344\275\231\345\206\205\345\256\271"
.Llit_92:
  .quad 24
  .ascii "\350\276\223\345\205\245\345\220\216\346\234\211\345\244\232\344\275\231\345\206\205\345\256\271"
.Llit_93:
  .quad 27
  .ascii "\346\234\237\346\234\233\351\200\227\345\217\267\346\210\226\345\217\263\346\226\271\346\213\254\345\217\267"
.Llit_94:
  .quad 21
  .ascii "do \350\257\255\345\217\245\347\274\251\350\277\233\344\270\215\350\266\263"
.Llit_95:
  .quad 30
  .ascii "do \345\235\227\350\207\263\345\260\221\351\234\200\350\246\201\344\270\200\346\235\241\350\257\255\345\217\245"
.Llit_96:
  .quad 30
  .ascii "do \345\235\227\345\277\205\351\241\273\344\273\245\350\241\250\350\276\276\345\274\217\347\273\223\345\260\276"
.Llit_97:
  .quad 17
  .ascii "case \347\274\272\345\260\221\345\210\206\346\224\257"
.Llit_98:
  .quad 23
  .ascii "case \345\210\206\346\224\257\347\274\251\350\277\233\344\270\215\350\266\263"
.Llit_99:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.LexParse.lexAll\000"
.Llit_100:
  .quad 27
  .ascii "LX_UnterminatedBlockComment"
.Llit_101:
  .quad 21
  .ascii "LX_UnterminatedString"
.Llit_102:
  .quad 28
  .ascii "LX_UnterminatedInterpolation"
.Llit_103:
  .quad 16
  .ascii "LX_UnknownEscape"
.Llit_104:
  .quad 22
  .ascii "LX_UnexpectedCharacter"
.Llit_105:
  .quad 23
  .ascii "LX_IntLiteralOutOfRange"
.Llit_106:
  .quad 60
  .ascii "integer literal is out of range (max is 9223372036854775807)"
.Llit_107:
  .quad 20
  .ascii "unexpected character"
.Llit_108:
  .quad 23
  .ascii "unknown escape sequence"
.Llit_109:
  .quad 57
  .ascii "unterminated string interpolation (missing closing brace)"
.Llit_110:
  .quad 27
  .ascii "unterminated string literal"
.Llit_111:
  .quad 26
  .ascii "unterminated block comment"
.Llit_112:
  .quad 27
  .ascii "\346\225\264\346\225\260\345\255\227\351\235\242\351\207\217\350\266\205\345\207\272\350\214\203\345\233\264"
.Llit_113:
  .quad 21
  .ascii "\346\227\240\346\263\225\350\257\206\345\210\253\347\232\204\345\255\227\347\254\246"
.Llit_114:
  .quad 18
  .ascii "\346\234\252\347\237\245\350\275\254\344\271\211\345\272\217\345\210\227"
.Llit_115:
  .quad 27
  .ascii "\345\255\227\347\254\246\344\270\262\346\217\222\345\200\274\346\264\236\346\234\252\351\227\255\345\220\210"
.Llit_116:
  .quad 27
  .ascii "\345\255\227\347\254\246\344\270\262\345\255\227\351\235\242\351\207\217\346\234\252\351\227\255\345\220\210"
.Llit_117:
  .quad 18
  .ascii "\345\235\227\346\263\250\351\207\212\346\234\252\351\227\255\345\220\210"
.Llit_118:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.LexParse.psAll\000"
.Llit_119:
  .quad 21
  .ascii "PS_CaseAltNotIndented"
.Llit_120:
  .quad 23
  .ascii "PS_CaseNeedsAlternative"
.Llit_121:
  .quad 25
  .ascii "PS_DoBlockMustEndWithExpr"
.Llit_122:
  .quad 24
  .ascii "PS_DoBlockNeedsStatement"
.Llit_123:
  .quad 25
  .ascii "PS_DoStatementNotIndented"
.Llit_124:
  .quad 25
  .ascii "PS_ExpectedCommaOrBracket"
.Llit_125:
  .quad 21
  .ascii "PS_ExpectedEndOfInput"
.Llit_126:
  .quad 20
  .ascii "PS_ExpectedEndOfExpr"
.Llit_127:
  .quad 21
  .ascii "PS_ExpectedExportItem"
.Llit_128:
  .quad 21
  .ascii "PS_ExpectedExpression"
.Llit_129:
  .quad 21
  .ascii "PS_ExpectedIdentifier"
.Llit_130:
  .quad 25
  .ascii "PS_ExpectedInstanceMethod"
.Llit_131:
  .quad 21
  .ascii "PS_ExpectedLetBinding"
.Llit_132:
  .quad 18
  .ascii "PS_ExpectedPattern"
.Llit_133:
  .quad 29
  .ascii "PS_ExpectedRecordFieldPattern"
.Llit_134:
  .quad 23
  .ascii "PS_ExpectedTopLevelDecl"
.Llit_135:
  .quad 24
  .ascii "PS_RepeatedPatternBinder"
.Llit_136:
  .quad 20
  .ascii "PS_TemplateHoleEmpty"
.Llit_137:
  .quad 20
  .ascii "PS_TemplateInPattern"
.Llit_138:
  .quad 18
  .ascii "PS_ExprNotIndented"
.Llit_139:
  .quad 24
  .ascii "PS_LetBindingNotIndented"
.Llit_140:
  .quad 24
  .ascii "PS_PiBinderNameNotSimple"
.Llit_141:
  .quad 23
  .ascii "PS_UnexpectedEndOfInput"
.Llit_142:
  .quad 31
  .ascii "PS_UnexpectedIndentAfterCaseAlt"
.Llit_143:
  .quad 25
  .ascii "PS_UnexpectedIndentInData"
.Llit_144:
  .quad 23
  .ascii "PS_UnexpectedIndentInDo"
.Llit_145:
  .quad 29
  .ascii "PS_UnexpectedIndentInInstance"
.Llit_146:
  .quad 27
  .ascii "PS_UnexpectedIndentInRecord"
.Llit_147:
  .quad 26
  .ascii "PS_UnexpectedIndentInClass"
.Llit_148:
  .quad 28
  .ascii "PS_UnexpectedIndentInBinding"
.Llit_149:
  .quad 22
  .ascii "PS_ExpectedFixityLevel"
.Llit_150:
  .quad 19
  .ascii "PS_FixityLevelRange"
.Llit_151:
  .quad 28
  .ascii "PS_ConstraintUnsupportedHere"
.Llit_152:
  .quad 24
  .ascii "PS_HandleClauseNeedsCtor"
.Llit_153:
  .quad 26
  .ascii "PS_HandleClauseNotIndented"
.Llit_154:
  .quad 22
  .ascii "PS_HandleNeedsOpClause"
.Llit_155:
  .quad 24
  .ascii "PS_HandleReturnMisplaced"
.Llit_156:
  .quad 33
  .ascii "PS_HandleContinuationNameMismatch"
.Llit_157:
  .quad 23
  .ascii "PS_WhereSigBeforeClause"
.Llit_158:
  .quad 20
  .ascii "PS_WhereSigDuplicate"
.Llit_159:
  .quad 22
  .ascii "PS_WhereSigMultiClause"
.Llit_160:
  .quad 16
  .ascii "PS_WhereSigNoDef"
.Llit_161:
  .quad 23
  .ascii "PS_ExpectedDeclAtColumn"
.Llit_162:
  .quad 16
  .ascii "PS_ExpectedToken"
.Llit_163:
  .quad 20
  .ascii "PS_ClauseNotAdjacent"
.Llit_164:
  .quad 22
  .ascii "PS_DefinitionDuplicate"
.Llit_165:
  .quad 17
  .ascii "PS_ClauseShadowed"
.Llit_166:
  .quad 23
  .ascii "PS_TupleTooManyElements"
.Llit_167:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.LexParse.lexMsg\000"
.Llit_168:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.LexParse.psMsg\000"
.Llit_169:
  .quad 41
  .ascii "Vunac.Base.ErrorCatalog.LexParse.psErrAt\000"
.Llit_170:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 47
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 47
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 46
  jne .L3
  .L1x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 45
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 44
  jne .L7
  .L5x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 43
  jne .L9
  .L7x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 42
  jne .L11
  .L9x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, rdx
  jmp .L12
  .L11:
  cmp rbx, 41
  jne .L13
  .L11x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  jmp .L14
  .L13:
  cmp rbx, 40
  jne .L15
  .L13x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, rdx
  jmp .L16
  .L15:
  cmp rbx, 39
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  jmp .L18
  .L17:
  cmp rbx, 38
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, rdx
  jmp .L20
  .L19:
  cmp rbx, 37
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, rdx
  jmp .L22
  .L21:
  cmp rbx, 36
  jne .L23
  .L21x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  jmp .L24
  .L23:
  cmp rbx, 35
  jne .L25
  .L23x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  jmp .L26
  .L25:
  cmp rbx, 34
  jne .L27
  .L25x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, rdx
  jmp .L28
  .L27:
  cmp rbx, 33
  jne .L29
  .L27x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, rdx
  jmp .L30
  .L29:
  cmp rbx, 32
  jne .L31
  .L29x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, rdx
  jmp .L32
  .L31:
  cmp rbx, 31
  jne .L33
  .L31x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 30
  jne .L35
  .L33x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, rdx
  jmp .L36
  .L35:
  cmp rbx, 29
  jne .L37
  .L35x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  jmp .L38
  .L37:
  cmp rbx, 28
  jne .L39
  .L37x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, rdx
  jmp .L40
  .L39:
  cmp rbx, 27
  jne .L41
  .L39x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, rdx
  jmp .L42
  .L41:
  cmp rbx, 26
  jne .L43
  .L41x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, rdx
  jmp .L44
  .L43:
  cmp rbx, 25
  jne .L45
  .L43x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, rdx
  jmp .L46
  .L45:
  cmp rbx, 24
  jne .L47
  .L45x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, rdx
  jmp .L48
  .L47:
  cmp rbx, 23
  jne .L49
  .L47x:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, rdx
  jmp .L50
  .L49:
  cmp rbx, 22
  jne .L51
  .L49x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  jmp .L52
  .L51:
  cmp rbx, 21
  jne .L53
  .L51x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 20
  jne .L55
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, rdx
  jmp .L56
  .L55:
  cmp rbx, 19
  jne .L57
  .L55x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, rdx
  jmp .L58
  .L57:
  cmp rbx, 18
  jne .L59
  .L57x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, rdx
  jmp .L60
  .L59:
  cmp rbx, 17
  jne .L61
  .L59x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, rdx
  jmp .L62
  .L61:
  cmp rbx, 16
  jne .L63
  .L61x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, rdx
  jmp .L64
  .L63:
  cmp rbx, 15
  jne .L65
  .L63x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  jmp .L66
  .L65:
  cmp rbx, 14
  jne .L67
  .L65x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  jmp .L68
  .L67:
  cmp rbx, 13
  jne .L69
  .L67x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  jmp .L70
  .L69:
  cmp rbx, 12
  jne .L71
  .L69x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L72
  .L71:
  cmp rbx, 11
  jne .L73
  .L71x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L74
  .L73:
  cmp rbx, 10
  jne .L75
  .L73x:
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L76
  .L75:
  cmp rbx, 9
  jne .L77
  .L75x:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L78
  .L77:
  cmp rbx, 8
  jne .L79
  .L77x:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L80
  .L79:
  cmp rbx, 7
  jne .L81
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L82
  .L81:
  cmp rbx, 6
  jne .L83
  .L81x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L84
  .L83:
  cmp rbx, 5
  jne .L85
  .L83x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L86
  .L85:
  cmp rbx, 4
  jne .L87
  .L85x:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L88
  .L87:
  cmp rbx, 3
  jne .L89
  .L87x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L90
  .L89:
  cmp rbx, 2
  jne .L91
  .L89x:
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L92
  .L91:
  cmp rbx, 1
  jne .L93
  .L91x:
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L94
  .L93:
  test rbx, rbx
  jne .L95
  .L93x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L96
  .L95:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L96:
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  .L84:
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  .L56:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L97:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 47
  jne .L98
  lea rax, [rip + .Llit_2]
  jmp .L99
  .L98:
  cmp rbx, 46
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_3]
  jmp .L101
  .L100:
  cmp rbx, 45
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_4]
  jmp .L103
  .L102:
  cmp rbx, 44
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_5]
  jmp .L105
  .L104:
  cmp rbx, 41
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_6]
  jmp .L107
  .L106:
  cmp rbx, 40
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_7]
  jmp .L109
  .L108:
  cmp rbx, 39
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_8]
  jmp .L111
  .L110:
  cmp rbx, 38
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_9]
  jmp .L113
  .L112:
  cmp rbx, 43
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_10]
  jmp .L115
  .L114:
  cmp rbx, 42
  jne .L116
  .L114x:
  lea rax, [rip + .Llit_11]
  jmp .L117
  .L116:
  cmp rbx, 37
  jne .L118
  .L116x:
  lea rax, [rip + .Llit_12]
  jmp .L119
  .L118:
  cmp rbx, 36
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_13]
  jmp .L121
  .L120:
  cmp rbx, 35
  jne .L122
  .L120x:
  lea rax, [rip + .Llit_14]
  jmp .L123
  .L122:
  cmp rbx, 34
  jne .L124
  .L122x:
  lea rax, [rip + .Llit_15]
  jmp .L125
  .L124:
  cmp rbx, 33
  jne .L126
  .L124x:
  lea rax, [rip + .Llit_16]
  jmp .L127
  .L126:
  cmp rbx, 32
  jne .L128
  .L126x:
  lea rax, [rip + .Llit_17]
  jmp .L129
  .L128:
  cmp rbx, 31
  jne .L130
  .L128x:
  lea rax, [rip + .Llit_18]
  jmp .L131
  .L130:
  cmp rbx, 30
  jne .L132
  .L130x:
  lea rax, [rip + .Llit_19]
  jmp .L133
  .L132:
  cmp rbx, 29
  jne .L134
  .L132x:
  lea rax, [rip + .Llit_20]
  jmp .L135
  .L134:
  cmp rbx, 28
  jne .L136
  .L134x:
  lea rax, [rip + .Llit_21]
  jmp .L137
  .L136:
  cmp rbx, 27
  jne .L138
  .L136x:
  lea rax, [rip + .Llit_22]
  jmp .L139
  .L138:
  cmp rbx, 26
  jne .L140
  .L138x:
  lea rax, [rip + .Llit_23]
  jmp .L141
  .L140:
  cmp rbx, 25
  jne .L142
  .L140x:
  lea rax, [rip + .Llit_24]
  jmp .L143
  .L142:
  cmp rbx, 24
  jne .L144
  .L142x:
  lea rax, [rip + .Llit_25]
  jmp .L145
  .L144:
  cmp rbx, 23
  jne .L146
  .L144x:
  lea rax, [rip + .Llit_26]
  jmp .L147
  .L146:
  cmp rbx, 22
  jne .L148
  .L146x:
  lea rax, [rip + .Llit_27]
  jmp .L149
  .L148:
  cmp rbx, 21
  jne .L150
  .L148x:
  lea rax, [rip + .Llit_28]
  jmp .L151
  .L150:
  cmp rbx, 20
  jne .L152
  .L150x:
  lea rax, [rip + .Llit_29]
  jmp .L153
  .L152:
  cmp rbx, 19
  jne .L154
  .L152x:
  lea rax, [rip + .Llit_30]
  jmp .L155
  .L154:
  cmp rbx, 18
  jne .L156
  .L154x:
  lea rax, [rip + .Llit_31]
  jmp .L157
  .L156:
  cmp rbx, 17
  jne .L158
  .L156x:
  lea rax, [rip + .Llit_32]
  jmp .L159
  .L158:
  cmp rbx, 16
  jne .L160
  .L158x:
  lea rax, [rip + .Llit_33]
  jmp .L161
  .L160:
  cmp rbx, 15
  jne .L162
  .L160x:
  lea rax, [rip + .Llit_34]
  jmp .L163
  .L162:
  cmp rbx, 14
  jne .L164
  .L162x:
  lea rax, [rip + .Llit_35]
  jmp .L165
  .L164:
  cmp rbx, 13
  jne .L166
  .L164x:
  lea rax, [rip + .Llit_36]
  jmp .L167
  .L166:
  cmp rbx, 12
  jne .L168
  .L166x:
  lea rax, [rip + .Llit_37]
  jmp .L169
  .L168:
  cmp rbx, 11
  jne .L170
  .L168x:
  lea rax, [rip + .Llit_38]
  jmp .L171
  .L170:
  cmp rbx, 10
  jne .L172
  .L170x:
  lea rax, [rip + .Llit_39]
  jmp .L173
  .L172:
  cmp rbx, 9
  jne .L174
  .L172x:
  lea rax, [rip + .Llit_40]
  jmp .L175
  .L174:
  cmp rbx, 8
  jne .L176
  .L174x:
  lea rax, [rip + .Llit_41]
  jmp .L177
  .L176:
  cmp rbx, 7
  jne .L178
  .L176x:
  lea rax, [rip + .Llit_42]
  jmp .L179
  .L178:
  cmp rbx, 6
  jne .L180
  .L178x:
  lea rax, [rip + .Llit_43]
  jmp .L181
  .L180:
  cmp rbx, 5
  jne .L182
  .L180x:
  lea rax, [rip + .Llit_44]
  jmp .L183
  .L182:
  cmp rbx, 4
  jne .L184
  .L182x:
  lea rax, [rip + .Llit_45]
  jmp .L185
  .L184:
  cmp rbx, 3
  jne .L186
  .L184x:
  lea rax, [rip + .Llit_46]
  jmp .L187
  .L186:
  cmp rbx, 2
  jne .L188
  .L186x:
  lea rax, [rip + .Llit_47]
  jmp .L189
  .L188:
  cmp rbx, 1
  jne .L190
  .L188x:
  lea rax, [rip + .Llit_48]
  jmp .L191
  .L190:
  test rbx, rbx
  jne .L192
  .L190x:
  lea rax, [rip + .Llit_49]
  jmp .L193
  .L192:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L193:
  .L191:
  .L189:
  .L187:
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  .L173:
  .L171:
  .L169:
  .L167:
  .L165:
  .L163:
  .L161:
  .L159:
  .L157:
  .L155:
  .L153:
  .L151:
  .L149:
  .L147:
  .L145:
  .L143:
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  .L129:
  .L127:
  .L125:
  .L123:
  .L121:
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L101:
  .L99:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L194:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 47
  jne .L195
  lea rax, [rip + .Llit_51]
  jmp .L196
  .L195:
  cmp rbx, 46
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_52]
  jmp .L198
  .L197:
  cmp rbx, 45
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_53]
  jmp .L200
  .L199:
  cmp rbx, 44
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_54]
  jmp .L202
  .L201:
  cmp rbx, 43
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_55]
  jmp .L204
  .L203:
  cmp rbx, 42
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_56]
  jmp .L206
  .L205:
  cmp rbx, 41
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_57]
  jmp .L208
  .L207:
  cmp rbx, 40
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_58]
  jmp .L210
  .L209:
  cmp rbx, 39
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_59]
  jmp .L212
  .L211:
  cmp rbx, 38
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_60]
  jmp .L214
  .L213:
  cmp rbx, 37
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_61]
  jmp .L216
  .L215:
  cmp rbx, 36
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_62]
  jmp .L218
  .L217:
  cmp rbx, 35
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_63]
  jmp .L220
  .L219:
  cmp rbx, 34
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_64]
  jmp .L222
  .L221:
  cmp rbx, 33
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_65]
  jmp .L224
  .L223:
  cmp rbx, 32
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_66]
  jmp .L226
  .L225:
  cmp rbx, 31
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_67]
  jmp .L228
  .L227:
  cmp rbx, 30
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_68]
  jmp .L230
  .L229:
  cmp rbx, 29
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_69]
  jmp .L232
  .L231:
  cmp rbx, 28
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_70]
  jmp .L234
  .L233:
  cmp rbx, 27
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_71]
  jmp .L236
  .L235:
  cmp rbx, 26
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_72]
  jmp .L238
  .L237:
  cmp rbx, 25
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_73]
  jmp .L240
  .L239:
  cmp rbx, 24
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_74]
  jmp .L242
  .L241:
  cmp rbx, 23
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_75]
  jmp .L244
  .L243:
  cmp rbx, 22
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_76]
  jmp .L246
  .L245:
  cmp rbx, 21
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_77]
  jmp .L248
  .L247:
  cmp rbx, 20
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_78]
  jmp .L250
  .L249:
  cmp rbx, 19
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_79]
  jmp .L252
  .L251:
  cmp rbx, 18
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_80]
  jmp .L254
  .L253:
  cmp rbx, 17
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_81]
  jmp .L256
  .L255:
  cmp rbx, 16
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_82]
  jmp .L258
  .L257:
  cmp rbx, 15
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_83]
  jmp .L260
  .L259:
  cmp rbx, 14
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_84]
  jmp .L262
  .L261:
  cmp rbx, 13
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_85]
  jmp .L264
  .L263:
  cmp rbx, 12
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_86]
  jmp .L266
  .L265:
  cmp rbx, 11
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_87]
  jmp .L268
  .L267:
  cmp rbx, 10
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_88]
  jmp .L270
  .L269:
  cmp rbx, 9
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_89]
  jmp .L272
  .L271:
  cmp rbx, 8
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_90]
  jmp .L274
  .L273:
  cmp rbx, 7
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_91]
  jmp .L276
  .L275:
  cmp rbx, 6
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_92]
  jmp .L278
  .L277:
  cmp rbx, 5
  jne .L279
  .L277x:
  lea rax, [rip + .Llit_93]
  jmp .L280
  .L279:
  cmp rbx, 4
  jne .L281
  .L279x:
  lea rax, [rip + .Llit_94]
  jmp .L282
  .L281:
  cmp rbx, 3
  jne .L283
  .L281x:
  lea rax, [rip + .Llit_95]
  jmp .L284
  .L283:
  cmp rbx, 2
  jne .L285
  .L283x:
  lea rax, [rip + .Llit_96]
  jmp .L286
  .L285:
  cmp rbx, 1
  jne .L287
  .L285x:
  lea rax, [rip + .Llit_97]
  jmp .L288
  .L287:
  test rbx, rbx
  jne .L289
  .L287x:
  lea rax, [rip + .Llit_98]
  jmp .L290
  .L289:
  lea rdi, [rip + .Llit_50]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L290:
  .L288:
  .L286:
  .L284:
  .L282:
  .L280:
  .L278:
  .L276:
  .L274:
  .L272:
  .L270:
  .L268:
  .L266:
  .L264:
  .L262:
  .L260:
  .L258:
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L246:
  .L244:
  .L242:
  .L240:
  .L238:
  .L236:
  .L234:
  .L232:
  .L230:
  .L228:
  .L226:
  .L224:
  .L222:
  .L220:
  .L218:
  .L216:
  .L214:
  .L212:
  .L210:
  .L208:
  .L206:
  .L204:
  .L202:
  .L200:
  .L198:
  .L196:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allLexDiagCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allLexDiagCodes:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9357]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll_lam291
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll_lam291:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov r13, [rdx]
  test r13, r13
  jne .L292
  lea rax, [rip + .Llit_100]
  jmp .L293
  .L292:
  cmp r13, 1
  jne .L294
  lea rax, [rip + .Llit_101]
  jmp .L295
  .L294:
  cmp r13, 2
  jne .L296
  lea rax, [rip + .Llit_102]
  jmp .L297
  .L296:
  cmp r13, 3
  jne .L298
  lea rax, [rip + .Llit_103]
  jmp .L299
  .L298:
  cmp r13, 4
  jne .L300
  lea rax, [rip + .Llit_104]
  jmp .L301
  .L300:
  cmp r13, 5
  jne .L302
  lea rax, [rip + .Llit_105]
  jmp .L303
  .L302:
  lea rdi, [rip + .Llit_99]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-24]
  call rt_trap_case
  .L303:
  .L301:
  .L299:
  .L297:
  .L295:
  .L293:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov r12, [rdx]
  cmp r12, 5
  jne .L304
  lea rax, [rip + .Llit_106]
  jmp .L305
  .L304:
  cmp r12, 4
  jne .L306
  lea rax, [rip + .Llit_107]
  jmp .L307
  .L306:
  cmp r12, 3
  jne .L308
  lea rax, [rip + .Llit_108]
  jmp .L309
  .L308:
  cmp r12, 2
  jne .L310
  lea rax, [rip + .Llit_109]
  jmp .L311
  .L310:
  cmp r12, 1
  jne .L312
  lea rax, [rip + .Llit_110]
  jmp .L313
  .L312:
  test r12, r12
  jne .L314
  lea rax, [rip + .Llit_111]
  jmp .L315
  .L314:
  lea rdi, [rip + .Llit_99]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L315:
  .L313:
  .L311:
  .L309:
  .L307:
  .L305:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 5
  jne .L316
  lea rax, [rip + .Llit_112]
  jmp .L317
  .L316:
  cmp rbx, 4
  jne .L318
  lea rax, [rip + .Llit_113]
  jmp .L319
  .L318:
  cmp rbx, 3
  jne .L320
  lea rax, [rip + .Llit_114]
  jmp .L321
  .L320:
  cmp rbx, 2
  jne .L322
  lea rax, [rip + .Llit_115]
  jmp .L323
  .L322:
  cmp rbx, 1
  jne .L324
  lea rax, [rip + .Llit_116]
  jmp .L325
  .L324:
  test rbx, rbx
  jne .L326
  lea rax, [rip + .Llit_117]
  jmp .L327
  .L326:
  lea rdi, [rip + .Llit_99]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-72]
  call rt_trap_case
  .L327:
  .L325:
  .L323:
  .L321:
  .L319:
  .L317:
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll_lam291_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allLexDiagCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allPsDiagCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allPsDiagCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 1536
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1352], rdx
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1448], rdx
  call rt_alloc32
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1464], rdx
  call rt_alloc32
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1480], rdx
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1496], rdx
  call rt_alloc32
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1512], rdx
  call rt_alloc32
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc32
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll_lam328
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll_lam328:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L329
  lea rax, [rip + .Llit_119]
  jmp .L330
  .L329:
  cmp rbx, 1
  jne .L331
  lea rax, [rip + .Llit_120]
  jmp .L332
  .L331:
  cmp rbx, 2
  jne .L333
  lea rax, [rip + .Llit_121]
  jmp .L334
  .L333:
  cmp rbx, 3
  jne .L335
  lea rax, [rip + .Llit_122]
  jmp .L336
  .L335:
  cmp rbx, 4
  jne .L337
  lea rax, [rip + .Llit_123]
  jmp .L338
  .L337:
  cmp rbx, 5
  jne .L339
  lea rax, [rip + .Llit_124]
  jmp .L340
  .L339:
  cmp rbx, 6
  jne .L341
  lea rax, [rip + .Llit_125]
  jmp .L342
  .L341:
  cmp rbx, 7
  jne .L343
  lea rax, [rip + .Llit_126]
  jmp .L344
  .L343:
  cmp rbx, 8
  jne .L345
  lea rax, [rip + .Llit_127]
  jmp .L346
  .L345:
  cmp rbx, 9
  jne .L347
  lea rax, [rip + .Llit_128]
  jmp .L348
  .L347:
  cmp rbx, 10
  jne .L349
  lea rax, [rip + .Llit_129]
  jmp .L350
  .L349:
  cmp rbx, 11
  jne .L351
  lea rax, [rip + .Llit_130]
  jmp .L352
  .L351:
  cmp rbx, 12
  jne .L353
  lea rax, [rip + .Llit_131]
  jmp .L354
  .L353:
  cmp rbx, 13
  jne .L355
  lea rax, [rip + .Llit_132]
  jmp .L356
  .L355:
  cmp rbx, 14
  jne .L357
  lea rax, [rip + .Llit_133]
  jmp .L358
  .L357:
  cmp rbx, 15
  jne .L359
  lea rax, [rip + .Llit_134]
  jmp .L360
  .L359:
  cmp rbx, 16
  jne .L361
  lea rax, [rip + .Llit_135]
  jmp .L362
  .L361:
  cmp rbx, 17
  jne .L363
  lea rax, [rip + .Llit_136]
  jmp .L364
  .L363:
  cmp rbx, 18
  jne .L365
  lea rax, [rip + .Llit_137]
  jmp .L366
  .L365:
  cmp rbx, 19
  jne .L367
  lea rax, [rip + .Llit_138]
  jmp .L368
  .L367:
  cmp rbx, 20
  jne .L369
  lea rax, [rip + .Llit_139]
  jmp .L370
  .L369:
  cmp rbx, 21
  jne .L371
  lea rax, [rip + .Llit_140]
  jmp .L372
  .L371:
  cmp rbx, 22
  jne .L373
  lea rax, [rip + .Llit_141]
  jmp .L374
  .L373:
  cmp rbx, 23
  jne .L375
  lea rax, [rip + .Llit_142]
  jmp .L376
  .L375:
  cmp rbx, 24
  jne .L377
  lea rax, [rip + .Llit_143]
  jmp .L378
  .L377:
  cmp rbx, 25
  jne .L379
  lea rax, [rip + .Llit_144]
  jmp .L380
  .L379:
  cmp rbx, 26
  jne .L381
  lea rax, [rip + .Llit_145]
  jmp .L382
  .L381:
  cmp rbx, 27
  jne .L383
  lea rax, [rip + .Llit_146]
  jmp .L384
  .L383:
  cmp rbx, 28
  jne .L385
  lea rax, [rip + .Llit_147]
  jmp .L386
  .L385:
  cmp rbx, 29
  jne .L387
  lea rax, [rip + .Llit_148]
  jmp .L388
  .L387:
  cmp rbx, 30
  jne .L389
  lea rax, [rip + .Llit_149]
  jmp .L390
  .L389:
  cmp rbx, 31
  jne .L391
  lea rax, [rip + .Llit_150]
  jmp .L392
  .L391:
  cmp rbx, 32
  jne .L393
  lea rax, [rip + .Llit_151]
  jmp .L394
  .L393:
  cmp rbx, 33
  jne .L395
  lea rax, [rip + .Llit_152]
  jmp .L396
  .L395:
  cmp rbx, 34
  jne .L397
  lea rax, [rip + .Llit_153]
  jmp .L398
  .L397:
  cmp rbx, 35
  jne .L399
  lea rax, [rip + .Llit_154]
  jmp .L400
  .L399:
  cmp rbx, 36
  jne .L401
  lea rax, [rip + .Llit_155]
  jmp .L402
  .L401:
  cmp rbx, 37
  jne .L403
  lea rax, [rip + .Llit_156]
  jmp .L404
  .L403:
  cmp rbx, 38
  jne .L405
  lea rax, [rip + .Llit_157]
  jmp .L406
  .L405:
  cmp rbx, 39
  jne .L407
  lea rax, [rip + .Llit_158]
  jmp .L408
  .L407:
  cmp rbx, 40
  jne .L409
  lea rax, [rip + .Llit_159]
  jmp .L410
  .L409:
  cmp rbx, 41
  jne .L411
  lea rax, [rip + .Llit_160]
  jmp .L412
  .L411:
  cmp rbx, 42
  jne .L413
  lea rax, [rip + .Llit_161]
  jmp .L414
  .L413:
  cmp rbx, 43
  jne .L415
  lea rax, [rip + .Llit_162]
  jmp .L416
  .L415:
  cmp rbx, 44
  jne .L417
  lea rax, [rip + .Llit_163]
  jmp .L418
  .L417:
  cmp rbx, 45
  jne .L419
  lea rax, [rip + .Llit_164]
  jmp .L420
  .L419:
  cmp rbx, 46
  jne .L421
  lea rax, [rip + .Llit_165]
  jmp .L422
  .L421:
  cmp rbx, 47
  jne .L423
  lea rax, [rip + .Llit_166]
  jmp .L424
  .L423:
  lea rdi, [rip + .Llit_118]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L424:
  .L422:
  .L420:
  .L418:
  .L416:
  .L414:
  .L412:
  .L410:
  .L408:
  .L406:
  .L404:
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
  .L360:
  .L358:
  .L356:
  .L354:
  .L352:
  .L350:
  .L348:
  .L346:
  .L344:
  .L342:
  .L340:
  .L338:
  .L336:
  .L334:
  .L332:
  .L330:
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psTemplate
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psDesc
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll_lam328_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_allPsDiagCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexMsg:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L425:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov r13, [rdx]
  cmp r13, 5
  jne .L426
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L427
  .L426:
  cmp r13, 4
  jne .L428
  .L426x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L429
  .L428:
  cmp r13, 3
  jne .L430
  .L428x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L431
  .L430:
  cmp r13, 2
  jne .L432
  .L430x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L433
  .L432:
  cmp r13, 1
  jne .L434
  .L432x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L435
  .L434:
  test r13, r13
  jne .L436
  .L434x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L437
  .L436:
  lea rdi, [rip + .Llit_167]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-32]
  call rt_trap_case
  .L437:
  .L435:
  .L433:
  .L431:
  .L429:
  .L427:
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L438
  lea rax, [rip + .Llit_100]
  jmp .L439
  .L438:
  cmp r12, 1
  jne .L440
  .L438x:
  lea rax, [rip + .Llit_101]
  jmp .L441
  .L440:
  cmp r12, 2
  jne .L442
  .L440x:
  lea rax, [rip + .Llit_102]
  jmp .L443
  .L442:
  cmp r12, 3
  jne .L444
  .L442x:
  lea rax, [rip + .Llit_103]
  jmp .L445
  .L444:
  cmp r12, 4
  jne .L446
  .L444x:
  lea rax, [rip + .Llit_104]
  jmp .L447
  .L446:
  cmp r12, 5
  jne .L448
  .L446x:
  lea rax, [rip + .Llit_105]
  jmp .L449
  .L448:
  lea rdi, [rip + .Llit_167]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-120]
  call rt_trap_case
  .L449:
  .L447:
  .L445:
  .L443:
  .L441:
  .L439:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 5
  jne .L450
  lea rax, [rip + .Llit_106]
  jmp .L451
  .L450:
  cmp rbx, 4
  jne .L452
  .L450x:
  lea rax, [rip + .Llit_107]
  jmp .L453
  .L452:
  cmp rbx, 3
  jne .L454
  .L452x:
  lea rax, [rip + .Llit_108]
  jmp .L455
  .L454:
  cmp rbx, 2
  jne .L456
  .L454x:
  lea rax, [rip + .Llit_109]
  jmp .L457
  .L456:
  cmp rbx, 1
  jne .L458
  .L456x:
  lea rax, [rip + .Llit_110]
  jmp .L459
  .L458:
  test rbx, rbx
  jne .L460
  .L458x:
  lea rax, [rip + .Llit_111]
  jmp .L461
  .L460:
  lea rdi, [rip + .Llit_167]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-144]
  call rt_trap_case
  .L461:
  .L459:
  .L457:
  .L455:
  .L453:
  .L451:
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-136]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psMsg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L462:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psCodeOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L463
  lea rax, [rip + .Llit_119]
  jmp .L464
  .L463:
  cmp rbx, 1
  jne .L465
  .L463x:
  lea rax, [rip + .Llit_120]
  jmp .L466
  .L465:
  cmp rbx, 2
  jne .L467
  .L465x:
  lea rax, [rip + .Llit_121]
  jmp .L468
  .L467:
  cmp rbx, 3
  jne .L469
  .L467x:
  lea rax, [rip + .Llit_122]
  jmp .L470
  .L469:
  cmp rbx, 4
  jne .L471
  .L469x:
  lea rax, [rip + .Llit_123]
  jmp .L472
  .L471:
  cmp rbx, 5
  jne .L473
  .L471x:
  lea rax, [rip + .Llit_124]
  jmp .L474
  .L473:
  cmp rbx, 6
  jne .L475
  .L473x:
  lea rax, [rip + .Llit_125]
  jmp .L476
  .L475:
  cmp rbx, 7
  jne .L477
  .L475x:
  lea rax, [rip + .Llit_126]
  jmp .L478
  .L477:
  cmp rbx, 8
  jne .L479
  .L477x:
  lea rax, [rip + .Llit_127]
  jmp .L480
  .L479:
  cmp rbx, 9
  jne .L481
  .L479x:
  lea rax, [rip + .Llit_128]
  jmp .L482
  .L481:
  cmp rbx, 10
  jne .L483
  .L481x:
  lea rax, [rip + .Llit_129]
  jmp .L484
  .L483:
  cmp rbx, 11
  jne .L485
  .L483x:
  lea rax, [rip + .Llit_130]
  jmp .L486
  .L485:
  cmp rbx, 12
  jne .L487
  .L485x:
  lea rax, [rip + .Llit_131]
  jmp .L488
  .L487:
  cmp rbx, 13
  jne .L489
  .L487x:
  lea rax, [rip + .Llit_132]
  jmp .L490
  .L489:
  cmp rbx, 14
  jne .L491
  .L489x:
  lea rax, [rip + .Llit_133]
  jmp .L492
  .L491:
  cmp rbx, 15
  jne .L493
  .L491x:
  lea rax, [rip + .Llit_134]
  jmp .L494
  .L493:
  cmp rbx, 16
  jne .L495
  .L493x:
  lea rax, [rip + .Llit_135]
  jmp .L496
  .L495:
  cmp rbx, 17
  jne .L497
  .L495x:
  lea rax, [rip + .Llit_136]
  jmp .L498
  .L497:
  cmp rbx, 18
  jne .L499
  .L497x:
  lea rax, [rip + .Llit_137]
  jmp .L500
  .L499:
  cmp rbx, 19
  jne .L501
  .L499x:
  lea rax, [rip + .Llit_138]
  jmp .L502
  .L501:
  cmp rbx, 20
  jne .L503
  .L501x:
  lea rax, [rip + .Llit_139]
  jmp .L504
  .L503:
  cmp rbx, 21
  jne .L505
  .L503x:
  lea rax, [rip + .Llit_140]
  jmp .L506
  .L505:
  cmp rbx, 22
  jne .L507
  .L505x:
  lea rax, [rip + .Llit_141]
  jmp .L508
  .L507:
  cmp rbx, 23
  jne .L509
  .L507x:
  lea rax, [rip + .Llit_142]
  jmp .L510
  .L509:
  cmp rbx, 24
  jne .L511
  .L509x:
  lea rax, [rip + .Llit_143]
  jmp .L512
  .L511:
  cmp rbx, 25
  jne .L513
  .L511x:
  lea rax, [rip + .Llit_144]
  jmp .L514
  .L513:
  cmp rbx, 26
  jne .L515
  .L513x:
  lea rax, [rip + .Llit_145]
  jmp .L516
  .L515:
  cmp rbx, 27
  jne .L517
  .L515x:
  lea rax, [rip + .Llit_146]
  jmp .L518
  .L517:
  cmp rbx, 28
  jne .L519
  .L517x:
  lea rax, [rip + .Llit_147]
  jmp .L520
  .L519:
  cmp rbx, 29
  jne .L521
  .L519x:
  lea rax, [rip + .Llit_148]
  jmp .L522
  .L521:
  cmp rbx, 30
  jne .L523
  .L521x:
  lea rax, [rip + .Llit_149]
  jmp .L524
  .L523:
  cmp rbx, 31
  jne .L525
  .L523x:
  lea rax, [rip + .Llit_150]
  jmp .L526
  .L525:
  cmp rbx, 32
  jne .L527
  .L525x:
  lea rax, [rip + .Llit_151]
  jmp .L528
  .L527:
  cmp rbx, 33
  jne .L529
  .L527x:
  lea rax, [rip + .Llit_152]
  jmp .L530
  .L529:
  cmp rbx, 34
  jne .L531
  .L529x:
  lea rax, [rip + .Llit_153]
  jmp .L532
  .L531:
  cmp rbx, 35
  jne .L533
  .L531x:
  lea rax, [rip + .Llit_154]
  jmp .L534
  .L533:
  cmp rbx, 36
  jne .L535
  .L533x:
  lea rax, [rip + .Llit_155]
  jmp .L536
  .L535:
  cmp rbx, 37
  jne .L537
  .L535x:
  lea rax, [rip + .Llit_156]
  jmp .L538
  .L537:
  cmp rbx, 38
  jne .L539
  .L537x:
  lea rax, [rip + .Llit_157]
  jmp .L540
  .L539:
  cmp rbx, 39
  jne .L541
  .L539x:
  lea rax, [rip + .Llit_158]
  jmp .L542
  .L541:
  cmp rbx, 40
  jne .L543
  .L541x:
  lea rax, [rip + .Llit_159]
  jmp .L544
  .L543:
  cmp rbx, 41
  jne .L545
  .L543x:
  lea rax, [rip + .Llit_160]
  jmp .L546
  .L545:
  cmp rbx, 42
  jne .L547
  .L545x:
  lea rax, [rip + .Llit_161]
  jmp .L548
  .L547:
  cmp rbx, 43
  jne .L549
  .L547x:
  lea rax, [rip + .Llit_162]
  jmp .L550
  .L549:
  cmp rbx, 44
  jne .L551
  .L549x:
  lea rax, [rip + .Llit_163]
  jmp .L552
  .L551:
  cmp rbx, 45
  jne .L553
  .L551x:
  lea rax, [rip + .Llit_164]
  jmp .L554
  .L553:
  cmp rbx, 46
  jne .L555
  .L553x:
  lea rax, [rip + .Llit_165]
  jmp .L556
  .L555:
  cmp rbx, 47
  jne .L557
  .L555x:
  lea rax, [rip + .Llit_166]
  jmp .L558
  .L557:
  lea rdi, [rip + .Llit_168]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-72]
  call rt_trap_case
  .L558:
  .L556:
  .L554:
  .L552:
  .L550:
  .L548:
  .L546:
  .L544:
  .L542:
  .L540:
  .L538:
  .L536:
  .L534:
  .L532:
  .L530:
  .L528:
  .L526:
  .L524:
  .L522:
  .L520:
  .L518:
  .L516:
  .L514:
  .L512:
  .L510:
  .L508:
  .L506:
  .L504:
  .L502:
  .L500:
  .L498:
  .L496:
  .L494:
  .L492:
  .L490:
  .L488:
  .L486:
  .L484:
  .L482:
  .L480:
  .L478:
  .L476:
  .L474:
  .L472:
  .L470:
  .L468:
  .L466:
  .L464:
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psTemplate
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-88]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErrAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErrAt:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L559:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 43
  jne .L560
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  lea rax, [rip + .Llit_170]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psMsg
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L561
  .L560:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  lea rax, [rip + .Llit_170]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-240], rdx
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psMsg
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L561:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L562:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + .Llit_170]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_array_empty
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexMsg
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErr0At
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErr0At:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L563:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_array_empty
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErrAt
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErr1At
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErr1At:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L564:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_array_empty
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErrAt
.section .note.GNU-stack,"",@progbits
