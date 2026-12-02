.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 74
  .ascii "a builtin effect in main's row may only use the default instance (got <0>)"
.Llit_1:
  .quad 39
  .ascii "main must not take parameters (got <0>)"
.Llit_2:
  .quad 72
  .ascii "<0> is only available in debug builds (remove it before a release build)"
.Llit_3:
  .quad 66
  .ascii "row must be Nil here (the action still has unhandled effects: <0>)"
.Llit_4:
  .quad 50
  .ascii "lambda <0> captures a linear value that may escape"
.Llit_5:
  .quad 64
  .ascii "top-level <0> has a linear type (linear values cannot be global)"
.Llit_6:
  .quad 62
  .ascii "linear value <0> can be bound or passed only at multiplicity 1"
.Llit_7:
  .quad 57
  .ascii "binder <0> has a linear type (its multiplicity must be 1)"
.Llit_8:
  .quad 65
  .ascii "binder <0> has a type-level domain, so its multiplicity must be 0"
.Llit_9:
  .quad 44
  .ascii "implicit binder <0> must have multiplicity 0"
.Llit_10:
  .quad 53
  .ascii "binder <0> has multiplicity 0 (it is used at runtime)"
.Llit_11:
  .quad 82
  .ascii "linear binder <0> must be used exactly once at runtime (it is used more than once)"
.Llit_12:
  .quad 73
  .ascii "linear binder <0> must be used exactly once at runtime (it is never used)"
.Llit_13:
  .quad 82
  .ascii "cannot derive <0>: type must have no type parameters and only nullary constructors"
.Llit_14:
  .quad 97
  .ascii "cannot derive <0> (supported: Show, Eq, Ord, Hashable, FromString, FromInt, FromFloat, Enumerate)"
.Llit_15:
  .quad 57
  .ascii "cannot derive <0>: type must have exactly one constructor"
.Llit_16:
  .quad 51
  .ascii "cannot derive <0>: field type must be <1> (got <2>)"
.Llit_17:
  .quad 58
  .ascii "cannot derive <0>: constructor must have exactly one field"
.Llit_18:
  .quad 19
  .ascii "unknown record: <0>"
.Llit_19:
  .quad 17
  .ascii "unknown field <0>"
.Llit_20:
  .quad 17
  .ascii "missing field <0>"
.Llit_21:
  .quad 15
  .ascii "duplicate field"
.Llit_22:
  .quad 56
  .ascii "newtype requires exactly one non-recursive runtime field"
.Llit_23:
  .quad 58
  .ascii "deriving via field is only allowed on newtype declarations"
.Llit_24:
  .quad 70
  .ascii "deriving via field requires a zero-cost single-field wrapper (newtype)"
.Llit_25:
  .quad 79
  .ascii "where binding <0> needs a type signature (write <1> : <type> before the clause)"
.Llit_26:
  .quad 37
  .ascii "type mismatch: case branch <0> vs <1>"
.Llit_27:
  .quad 36
  .ascii "type mismatch: expected <0>, got <1>"
.Llit_28:
  .quad 29
  .ascii "unsolved metavariable ?<0><1>"
.Llit_29:
  .quad 35
  .ascii "unknown constructor <0> in case <1>"
.Llit_30:
  .quad 50
  .ascii "<0> is only defined for Int and String (found <1>)"
.Llit_31:
  .quad 50
  .ascii "<0> is not defined for <1> (Ord instance required)"
.Llit_32:
  .quad 32
  .ascii "<0> is not a method of class <1>"
.Llit_33:
  .quad 45
  .ascii "constructor <0> is not strictly positive: <1>"
.Llit_34:
  .quad 55
  .ascii "constructor <0> has the wrong number of indices for <1>"
.Llit_35:
  .quad 20
  .ascii "constructor <0>: <1>"
.Llit_36:
  .quad 35
  .ascii "constructor <0> does not return <1>"
.Llit_37:
  .quad 52
  .ascii "expected a type (got <0> applied to these arguments)"
.Llit_38:
  .quad 87
  .ascii "all handle clauses must use constructors of the same operation family (got <0> and <1>)"
.Llit_39:
  .quad 44
  .ascii "ambiguous instance for <0> (candidates: <1>)"
.Llit_40:
  .quad 36
  .ascii "ambiguous name <0> (candidates: <1>)"
.Llit_41:
  .quad 43
  .ascii "ambiguous constructor <0> (candidates: <1>)"
.Llit_42:
  .quad 152
  .ascii "effect syntax (perform / handle) supports only op families indexed by their result type (<Op> : params -> Type -> Type with type-valued params); got <0>"
.Llit_43:
  .quad 74
  .ascii "cannot find the op family for <0> (expected <Op> : params -> Type -> Type)"
.Llit_44:
  .quad 90
  .ascii "cannot infer a type for this expression without an annotation (unsolved metavariable ?<0>)"
.Llit_45:
  .quad 17
  .ascii "unsolved hole <0>"
.Llit_46:
  .quad 16
  .ascii "unknown name <0>"
.Llit_47:
  .quad 48
  .ascii "unknown class <0> in instance head or constraint"
.Llit_48:
  .quad 35
  .ascii "signature for <0> has no definition"
.Llit_49:
  .quad 35
  .ascii "case is not exhaustive: missing <0>"
.Llit_50:
  .quad 140
  .ascii "template interpolation needs an Interp or Show instance for <0> (derive Show, define instance Interp <0>, or convert with show / strFromInt)"
.Llit_51:
  .quad 83
  .ascii "instance search gave up on <0>: recursion budget exhausted (not a missing instance)"
.Llit_52:
  .quad 25
  .ascii "no instance found for <0>"
.Llit_53:
  .quad 31
  .ascii "<0> needs exactly two arguments"
.Llit_54:
  .quad 72
  .ascii "instance declares method <0> more than once (same method, two spellings)"
.Llit_55:
  .quad 31
  .ascii "instance has unknown method <0>"
.Llit_56:
  .quad 109
  .ascii "cannot use == or /= on values of type <0> without an Eq instance (derive Eq or bring the Eq class into scope)"
.Llit_57:
  .quad 52
  .ascii "extern type is outside the supported FFI subset: <0>"
.Llit_58:
  .quad 25
  .ascii "expected a type (got <0>)"
.Llit_59:
  .quad 33
  .ascii "expected a type signature for <0>"
.Llit_60:
  .quad 27
  .ascii "duplicate signature for <0>"
.Llit_61:
  .quad 24
  .ascii "overlapping instance <0>"
.Llit_62:
  .quad 45
  .ascii "instance <0> requires superclass instance <1>"
.Llit_63:
  .quad 41
  .ascii "instance context cannot be satisfied: <0>"
.Llit_64:
  .quad 22
  .ascii "duplicate instance <0>"
.Llit_65:
  .quad 68
  .ascii "type mismatch: case branch <0> binds a different number of variables"
.Llit_66:
  .quad 45
  .ascii "cannot solve metavariable ?<0> (occurs check)"
.Llit_67:
  .quad 43
  .ascii "cannot solve higher-order metavariable ?<0>"
.Llit_68:
  .quad 64
  .ascii "cannot solve metavariable ?<0> (solution would escape its scope)"
.Llit_69:
  .quad 27
  .ascii "cannot redefine builtin <0>"
.Llit_70:
  .quad 86
  .ascii "termination analysis gave up on <0>: budget exhausted (not a proof of non-termination)"
.Llit_71:
  .quad 31
  .ascii "cannot prove termination of <0>"
.Llit_72:
  .quad 79
  .ascii "clause is unreachable: the earlier clauses already match every value it matches"
.Llit_73:
  .quad 49
  .ascii "branch for constructor <0> has too many arguments"
.Llit_74:
  .quad 34
  .ascii "axiom <0> cannot have a definition"
.Llit_75:
  .quad 35
  .ascii "universe level must be non-negative"
.Llit_76:
  .quad 53
  .ascii "type mismatch: constructor arguments differ in length"
.Llit_77:
  .quad 45
  .ascii "type mismatch: case branches differ in number"
.Llit_78:
  .quad 51
  .ascii "Type needs exactly one non-negative level (or none)"
.Llit_79:
  .quad 35
  .ascii "too many arguments (not a function)"
.Llit_80:
  .quad 75
  .ascii "record literal reached elaboration without being lowered to its constructor"
.Llit_81:
  .quad 40
  .ascii "pattern matrix recursion ran out of fuel"
.Llit_82:
  .quad 39
  .ascii "case supports only constructor patterns"
.Llit_83:
  .quad 41
  .ascii "case scrutinee is not an inductive family"
.Llit_84:
  .quad 56
  .ascii "Nat literal is out of range (max is 4611686018427387903)"
.Llit_85:
  .quad 44
  .ascii "nested patterns must be constructor patterns"
.Llit_86:
  .quad 58
  .ascii "lambda has more parameters than the expected function type"
.Llit_87:
  .quad 53
  .ascii "cannot infer the type of a lambda without a signature"
.Llit_88:
  .quad 18
  .ascii "invalid arrow type"
.Llit_89:
  .quad 62
  .ascii "case on Int / String accepts only literal or variable patterns"
.Llit_90:
  .quad 65
  .ascii "case on Int / String needs a variable or wildcard fallback branch"
.Llit_91:
  .quad 61
  .ascii "the @ override requires an implicit String instance parameter"
.Llit_92:
  .quad 40
  .ascii "classes must have at least one parameter"
.Llit_93:
  .quad 60
  .ascii "orphan instance: declare it in the class or head type module"
.Llit_94:
  .quad 49
  .ascii "instance is missing a class method implementation"
.Llit_95:
  .quad 63
  .ascii "constraint must be a class application (e.g. Eq a, Convert a b)"
.Llit_96:
  .quad 57
  .ascii "instance head must be a class application (e.g. Show Int)"
.Llit_97:
  .quad 43
  .ascii "index unification ran out of reduction fuel"
.Llit_98:
  .quad 58
  .ascii "branch is impossible (index constraints are unsatisfiable)"
.Llit_99:
  .quad 69
  .ascii "branch is impossible (its context contains an empty inductive family)"
.Llit_100:
  .quad 55
  .ascii "implicit parameters must be types or inductive families"
.Llit_101:
  .quad 56
  .ascii "cannot infer the type of a hole without an expected type"
.Llit_102:
  .quad 23
  .ascii "function has no clauses"
.Llit_103:
  .quad 64
  .ascii "do block must be lowered to bind applications before elaboration"
.Llit_104:
  .quad 39
  .ascii "definition parameters must be variables"
.Llit_105:
  .quad 49
  .ascii "definition has more parameters than its signature"
.Llit_106:
  .quad 62
  .ascii "data declaration kind must be a chain of arrows ending in Type"
.Llit_107:
  .quad 48
  .ascii "clause has more patterns than the function arity"
.Llit_108:
  .quad 31
  .ascii "catch-all branch must come last"
.Llit_109:
  .quad 80
  .ascii "linear capture check ran out of reduction fuel (program rejected conservatively)"
.Llit_110:
  .quad 54
  .ascii "case branch for constructor <0> is missing fields: <1>"
.Llit_111:
  .quad 59
  .ascii "case on Bool accepts only True, False, or variable patterns"
.Llit_112:
  .quad 96
  .ascii "\345\205\245\345\217\243\350\241\214\351\207\214\347\232\204\345\206\205\345\273\272\345\256\277\344\270\273\346\225\210\345\272\224\347\224\250\344\272\206\351\235\236 default \347\232\204\345\256\236\344\276\213\345\220\215\357\274\210entry \345\217\252\351\242\204\350\243\205\351\273\230\350\256\244\345\256\236\344\276\213\357\274\211"
.Llit_113:
  .quad 54
  .ascii "Enumerate \345\217\252\346\216\245\345\217\227\346\227\240\345\217\202\346\225\260\343\200\201\345\205\250\347\251\272\346\236\204\351\200\240\345\255\220\347\232\204 data"
.Llit_114:
  .quad 28
  .ascii "\344\270\215\346\224\257\346\214\201\350\257\245 deriving \347\261\273\345\236\213"
.Llit_115:
  .quad 27
  .ascii "deriving \351\234\200\350\246\201\345\215\225\346\236\204\351\200\240\345\255\220"
.Llit_116:
  .quad 30
  .ascii "deriving \347\232\204\345\255\227\346\256\265\347\261\273\345\236\213\344\270\215\347\254\246"
.Llit_117:
  .quad 33
  .ascii "deriving \351\234\200\350\246\201\345\215\225\345\255\227\346\256\265\346\236\204\351\200\240\345\255\220"
.Llit_118:
  .quad 16
  .ascii "\346\234\252\347\237\245\347\232\204 record"
.Llit_119:
  .quad 22
  .ascii "record \346\234\211\346\234\252\347\237\245\345\255\227\346\256\265"
.Llit_120:
  .quad 19
  .ascii "record \347\274\272\345\260\221\345\255\227\346\256\265"
.Llit_121:
  .quad 19
  .ascii "record \345\255\227\346\256\265\351\207\215\345\244\215"
.Llit_122:
  .quad 59
  .ascii "newtype \350\246\201\346\261\202\346\223\246\351\231\244\345\220\216\346\201\260\345\245\275\344\270\200\344\270\252\351\235\236\351\200\222\345\275\222\350\277\220\350\241\214\346\227\266\345\255\227\346\256\265"
.Llit_123:
  .quad 43
  .ascii "deriving via field \345\217\252\345\205\201\350\256\270 newtype \345\243\260\346\230\216"
.Llit_124:
  .quad 51
  .ascii "deriving via field \351\234\200\350\246\201\346\230\276\345\274\217\347\232\204\345\215\225\345\255\227\346\256\265 newtype"
.Llit_125:
  .quad 30
  .ascii "where \347\273\221\345\256\232\347\274\272\345\260\221\347\261\273\345\236\213\347\255\276\345\220\215"
.Llit_126:
  .quad 44
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232case \345\210\206\346\224\257\344\271\213\351\227\264\344\270\215\344\270\200\350\207\264"
.Llit_127:
  .quad 15
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215"
.Llit_128:
  .quad 21
  .ascii "\346\234\252\346\261\202\350\247\243\347\232\204\345\205\203\345\217\230\351\207\217"
.Llit_129:
  .quad 33
  .ascii "\345\210\206\346\224\257\347\232\204\346\236\204\351\200\240\345\255\220\344\270\215\345\261\236\344\272\216\350\257\245\346\227\217"
.Llit_130:
  .quad 37
  .ascii "\350\277\220\347\256\227\347\254\246\345\217\252\345\257\271 Int \345\222\214 String \345\256\232\344\271\211"
.Llit_131:
  .quad 30
  .ascii "\350\277\220\347\256\227\347\254\246\346\234\252\345\257\271\350\257\245\347\261\273\345\236\213\345\256\232\344\271\211"
.Llit_132:
  .quad 33
  .ascii "\345\220\215\345\255\227\344\270\215\346\230\257\350\257\245\347\261\273\345\236\213\347\261\273\347\232\204\346\226\271\346\263\225"
.Llit_133:
  .quad 66
  .ascii "\346\236\204\351\200\240\345\255\220\345\255\227\346\256\265\345\234\250\350\264\237\344\275\215\347\275\256\345\274\225\347\224\250\346\234\254\346\227\217\357\274\210\344\270\215\346\273\241\350\266\263\344\270\245\346\240\274\346\255\243\346\200\247\357\274\211"
.Llit_134:
  .quad 27
  .ascii "\346\236\204\351\200\240\345\255\220\347\264\242\345\274\225\344\270\252\346\225\260\344\270\215\347\254\246"
.Llit_135:
  .quad 30
  .ascii "\346\236\204\351\200\240\345\255\220\345\272\224\347\224\250\345\275\242\346\200\201\344\270\215\345\220\210\346\263\225"
.Llit_136:
  .quad 36
  .ascii "\346\236\204\351\200\240\345\255\220\346\262\241\346\234\211\350\277\224\345\233\236\346\211\200\345\243\260\346\230\216\347\232\204\346\227\217"
.Llit_137:
  .quad 24
  .ascii "\345\272\224\347\224\250\347\273\223\346\236\234\344\270\215\346\230\257\347\261\273\345\236\213"
.Llit_138:
  .quad 35
  .ascii "handle \345\255\220\345\217\245\347\232\204\346\236\204\351\200\240\345\255\220\350\267\250 op \346\227\217"
.Llit_139:
  .quad 33
  .ascii "\345\256\236\344\276\213\346\255\247\344\271\211\357\274\232\345\255\230\345\234\250\345\244\232\344\270\252\345\200\231\351\200\211"
.Llit_140:
  .quad 33
  .ascii "\345\220\215\345\255\227\346\255\247\344\271\211\357\274\232\345\255\230\345\234\250\345\244\232\344\270\252\345\200\231\351\200\211"
.Llit_141:
  .quad 36
  .ascii "\346\236\204\351\200\240\345\255\220\346\255\247\344\271\211\357\274\232\345\255\230\345\234\250\345\244\232\344\270\252\345\200\231\351\200\211"
.Llit_142:
  .quad 38
  .ascii "handle \350\257\255\346\263\225\344\270\215\346\224\257\346\214\201\350\257\245 op \346\227\217\345\275\242\347\212\266"
.Llit_143:
  .quad 24
  .ascii "\346\211\276\344\270\215\345\210\260\346\225\210\345\272\224\347\273\223\346\236\234\346\227\217"
.Llit_144:
  .quad 38
  .ascii "main \345\270\246\345\275\242\345\217\202\357\274\210\345\205\245\345\217\243\345\277\205\351\241\273\351\233\266\345\217\202\357\274\211"
.Llit_145:
  .quad 59
  .ascii "release \346\236\204\345\273\272\351\207\214\344\275\277\347\224\250 assert\343\200\201todo \347\255\211 debug-only \346\236\204\351\200\240"
.Llit_146:
  .quad 61
  .ascii "\346\225\210\346\236\234\350\277\220\350\241\214\345\205\245\345\217\243\344\273\215\346\234\211\346\234\252\345\244\204\347\220\206\346\225\210\345\272\224\357\274\210\350\241\214\345\277\205\351\241\273\344\270\272 Nil\357\274\211"
.Llit_147:
  .quad 37
  .ascii "lambda \346\215\225\350\216\267\347\272\277\346\200\247\345\200\274\344\270\224\345\217\257\350\203\275\351\200\203\351\200\270"
.Llit_148:
  .quad 33
  .ascii "\351\241\266\345\261\202\345\256\232\344\271\211\344\270\215\350\203\275\346\230\257\347\272\277\346\200\247\347\261\273\345\236\213"
.Llit_149:
  .quad 59
  .ascii "\347\272\277\346\200\247\345\200\274\345\217\252\350\203\275\345\234\250\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\244\204\347\273\221\345\256\232\346\210\226\344\274\240\351\200\222"
.Llit_150:
  .quad 40
  .ascii "\347\272\277\346\200\247\347\261\273\345\236\213\347\232\204 binder \347\224\250\351\207\217\345\277\205\351\241\273\344\270\272 1"
.Llit_151:
  .quad 37
  .ascii "\347\261\273\345\236\213\345\261\202 binder \347\232\204\347\224\250\351\207\217\345\277\205\351\241\273\344\270\272 0"
.Llit_152:
  .quad 34
  .ascii "\351\232\220\345\274\217 binder \347\232\204\347\224\250\351\207\217\345\277\205\351\241\273\344\270\272 0"
.Llit_153:
  .quad 44
  .ascii "\347\224\250\351\207\217\344\270\272 0 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\350\242\253\344\275\277\347\224\250"
.Llit_154:
  .quad 53
  .ascii "\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\344\275\277\347\224\250\345\244\232\344\272\216\344\270\200\346\254\241"
.Llit_155:
  .quad 44
  .ascii "\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\346\234\252\344\275\277\347\224\250"
.Llit_156:
  .quad 51
  .ascii "\346\227\240\346\263\225\346\216\250\346\226\255\347\261\273\345\236\213\357\274\210\345\255\230\345\234\250\346\234\252\346\261\202\350\247\243\347\232\204\345\205\203\345\217\230\351\207\217\357\274\211"
.Llit_157:
  .quad 15
  .ascii "\346\234\252\345\241\253\345\206\231\347\232\204\346\264\236"
.Llit_158:
  .quad 27
  .ascii "\345\274\225\347\224\250\344\272\206\346\234\252\347\273\221\345\256\232\347\232\204\345\220\215\345\255\227"
.Llit_159:
  .quad 15
  .ascii "\346\234\252\347\237\245\347\261\273\345\236\213\347\261\273"
.Llit_160:
  .quad 27
  .ascii "\347\255\276\345\220\215\346\262\241\346\234\211\345\257\271\345\272\224\347\232\204\345\256\232\344\271\211"
.Llit_161:
  .quad 35
  .ascii "case \350\246\206\347\233\226\346\200\247\344\270\215\350\266\263\357\274\232\347\274\272\345\260\221\345\210\206\346\224\257"
.Llit_162:
  .quad 35
  .ascii "\346\217\222\345\200\274\347\274\272\345\260\221 Interp \346\210\226 Show \345\256\236\344\276\213"
.Llit_163:
  .quad 48
  .ascii "\345\256\236\344\276\213\346\220\234\347\264\242\351\200\222\345\275\222\351\242\204\347\256\227\350\200\227\345\260\275\357\274\214\344\270\215\346\230\257\347\274\272\345\256\236\344\276\213"
.Llit_164:
  .quad 15
  .ascii "\346\211\276\344\270\215\345\210\260\345\256\236\344\276\213"
.Llit_165:
  .quad 24
  .ascii "\351\234\200\350\246\201\346\201\260\345\245\275\344\270\244\344\270\252\345\256\236\345\217\202"
.Llit_166:
  .quad 60
  .ascii "instance \351\207\215\345\244\215\345\243\260\346\230\216\345\220\214\344\270\200\347\261\273\345\236\213\347\261\273\346\226\271\346\263\225\357\274\210\344\270\244\347\247\215\345\206\231\346\263\225\357\274\211"
.Llit_167:
  .quad 36
  .ascii "instance \345\220\253\346\234\252\347\237\245\347\232\204\347\261\273\345\236\213\347\261\273\346\226\271\346\263\225"
.Llit_168:
  .quad 52
  .ascii "\347\233\270\347\255\211\346\257\224\350\276\203\351\234\200\350\246\201 Eq \345\256\236\344\276\213\357\274\210\346\262\241\346\234\211\346\263\233\345\236\213\345\205\234\345\272\225\357\274\211"
.Llit_169:
  .quad 39
  .ascii "extern \347\261\273\345\236\213\350\266\205\345\207\272\345\217\227\351\231\220\347\232\204 FFI \345\255\220\351\233\206"
.Llit_170:
  .quad 42
  .ascii "\351\234\200\350\246\201\347\261\273\345\236\213\357\274\210\350\257\245\350\241\250\350\276\276\345\274\217\344\270\215\346\230\257\347\261\273\345\236\213\357\274\211"
.Llit_171:
  .quad 18
  .ascii "\347\274\272\345\260\221\347\261\273\345\236\213\347\255\276\345\220\215"
.Llit_172:
  .quad 15
  .ascii "\351\207\215\345\244\215\347\232\204\347\255\276\345\220\215"
.Llit_173:
  .quad 15
  .ascii "\351\207\215\345\217\240\347\232\204\345\256\236\344\276\213"
.Llit_174:
  .quad 33
  .ascii "\345\256\236\344\276\213\347\274\272\345\260\221\346\211\200\351\234\200\347\232\204\347\210\266\347\261\273\345\256\236\344\276\213"
.Llit_175:
  .quad 27
  .ascii "\345\256\236\344\276\213\344\270\212\344\270\213\346\226\207\346\227\240\346\263\225\346\273\241\350\266\263"
.Llit_176:
  .quad 15
  .ascii "\351\207\215\345\244\215\347\232\204\345\256\236\344\276\213"
.Llit_177:
  .quad 53
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232case \345\210\206\346\224\257\347\273\221\345\256\232\347\232\204\345\217\230\351\207\217\346\225\260\344\270\215\345\220\214"
.Llit_178:
  .quad 36
  .ascii "\350\247\243\344\270\255\345\207\272\347\216\260\350\207\252\350\272\253\357\274\210occurs check\357\274\211"
.Llit_179:
  .quad 27
  .ascii "\351\253\230\351\230\266\345\205\203\345\217\230\351\207\217\346\227\240\346\263\225\346\261\202\350\247\243"
.Llit_180:
  .quad 36
  .ascii "\345\205\203\345\217\230\351\207\217\347\232\204\350\247\243\344\274\232\351\200\203\351\200\270\345\205\266\344\275\234\347\224\250\345\237\237"
.Llit_181:
  .quad 24
  .ascii "\344\270\215\350\203\275\351\207\215\345\256\232\344\271\211\345\206\205\345\273\272\345\220\215"
.Llit_182:
  .quad 87
  .ascii "\347\273\210\346\255\242\346\200\247\345\210\206\346\236\220\351\242\204\347\256\227\350\200\227\345\260\275\357\274\210\345\244\247\345\260\217\345\217\230\345\214\226\345\233\276\351\227\255\345\214\205\346\234\252\346\224\266\346\225\233\357\274\211\357\274\214\344\270\215\346\230\257\350\257\201\346\230\216\344\270\215\347\273\210\346\255\242"
.Llit_183:
  .quad 21
  .ascii "\346\227\240\346\263\225\350\257\201\346\230\216\347\273\210\346\255\242\346\200\247"
.Llit_184:
  .quad 36
  .ascii "\345\210\206\346\224\257\347\232\204\345\256\236\345\217\202\345\244\232\344\272\216\346\236\204\351\200\240\345\255\220\345\255\227\346\256\265"
.Llit_185:
  .quad 24
  .ascii "axiom \344\270\215\350\203\275\345\270\246\345\256\232\344\271\211\344\275\223"
.Llit_186:
  .quad 24
  .ascii "\345\256\207\345\256\231\345\261\202\347\272\247\345\277\205\351\241\273\351\235\236\350\264\237"
.Llit_187:
  .quad 45
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232\346\236\204\351\200\240\345\255\220\345\256\236\345\217\202\344\270\252\346\225\260\344\270\215\345\220\214"
.Llit_188:
  .quad 41
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232case \345\210\206\346\224\257\346\225\260\351\207\217\344\270\215\345\220\214"
.Llit_189:
  .quad 50
  .ascii "Type \351\234\200\350\246\201\346\201\260\345\245\275\344\270\200\344\270\252\351\235\236\350\264\237\345\261\202\347\272\247\346\210\226\344\270\215\345\270\246\345\261\202\347\272\247"
.Llit_190:
  .quad 30
  .ascii "\345\256\236\345\217\202\350\277\207\345\244\232\357\274\210\344\270\215\346\230\257\345\207\275\346\225\260\357\274\211"
.Llit_191:
  .quad 73
  .ascii "record \345\255\227\351\235\242\351\207\217\346\234\252\351\231\215\347\272\247\344\270\272\346\236\204\351\200\240\345\255\220\345\260\261\350\277\233\345\205\245\347\262\276\345\214\226\357\274\210\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\357\274\211"
.Llit_192:
  .quad 30
  .ascii "\346\250\241\345\274\217\347\237\251\351\230\265\351\200\222\345\275\222\350\200\227\345\260\275\347\207\203\346\226\231"
.Llit_193:
  .quad 29
  .ascii "case \345\217\252\346\224\257\346\214\201\346\236\204\351\200\240\345\255\220\346\250\241\345\274\217"
.Llit_194:
  .quad 32
  .ascii "case \347\232\204\346\243\200\346\237\245\351\241\271\344\270\215\346\230\257\345\275\222\347\272\263\346\227\217"
.Llit_195:
  .quad 25
  .ascii "Nat \345\255\227\351\235\242\351\207\217\350\266\205\345\207\272\350\214\203\345\233\264"
.Llit_196:
  .quad 36
  .ascii "\345\265\214\345\245\227\346\250\241\345\274\217\345\277\205\351\241\273\346\230\257\346\236\204\351\200\240\345\255\220\346\250\241\345\274\217"
.Llit_197:
  .quad 43
  .ascii "lambda \347\232\204\345\275\242\345\217\202\345\244\232\344\272\216\346\234\237\346\234\233\347\232\204\345\207\275\346\225\260\347\261\273\345\236\213"
.Llit_198:
  .quad 25
  .ascii "lambda \347\274\272\345\260\221\347\261\273\345\236\213\347\255\276\345\220\215"
.Llit_199:
  .quad 21
  .ascii "\347\256\255\345\244\264\347\261\273\345\236\213\344\270\215\345\220\210\346\263\225"
.Llit_200:
  .quad 61
  .ascii "Int\343\200\201String\343\200\201Nat \347\232\204 case \345\217\252\346\216\245\345\217\227\345\255\227\351\235\242\351\207\217\346\210\226\345\217\230\351\207\217\346\250\241\345\274\217"
.Llit_201:
  .quad 64
  .ascii "Int\343\200\201String\343\200\201Nat \347\232\204 case \351\234\200\350\246\201\345\217\230\351\207\217\346\210\226\351\200\232\351\205\215\347\254\246\345\205\234\345\272\225\345\210\206\346\224\257"
.Llit_202:
  .quad 40
  .ascii "@ \350\246\206\347\233\226\351\234\200\350\246\201\351\232\220\345\274\217 String \345\256\236\344\276\213\345\217\202\346\225\260"
.Llit_203:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\261\273\350\207\263\345\260\221\351\234\200\350\246\201\344\270\200\344\270\252\345\217\202\346\225\260"
.Llit_204:
  .quad 55
  .ascii "\345\256\236\344\276\213\345\272\224\345\243\260\346\230\216\345\234\250 class \346\210\226 head \347\261\273\345\236\213\347\232\204\345\256\232\344\271\211\346\250\241\345\235\227"
.Llit_205:
  .quad 36
  .ascii "instance \347\274\272\345\260\221\347\261\273\345\236\213\347\261\273\346\226\271\346\263\225\345\256\236\347\216\260"
.Llit_206:
  .quad 30
  .ascii "\347\272\246\346\235\237\345\277\205\351\241\273\346\230\257\347\261\273\345\236\213\347\261\273\345\272\224\347\224\250"
.Llit_207:
  .quad 36
  .ascii "instance \345\244\264\345\277\205\351\241\273\346\230\257\347\261\273\345\236\213\347\261\273\345\272\224\347\224\250"
.Llit_208:
  .quad 33
  .ascii "\347\264\242\345\274\225\345\275\222\344\270\200\345\214\226\350\200\227\345\260\275\345\275\222\347\272\246\347\207\203\346\226\231"
.Llit_209:
  .quad 45
  .ascii "\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276\357\274\210\347\264\242\345\274\225\347\272\246\346\235\237\344\270\215\345\217\257\346\273\241\350\266\263\357\274\211"
.Llit_210:
  .quad 45
  .ascii "\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276\357\274\210\344\270\212\344\270\213\346\226\207\345\220\253\347\251\272\345\275\222\347\272\263\346\227\217\357\274\211"
.Llit_211:
  .quad 39
  .ascii "\351\232\220\345\274\217\345\275\242\345\217\202\345\277\205\351\241\273\346\230\257\347\261\273\345\236\213\346\210\226\345\275\222\347\272\263\346\227\217"
.Llit_212:
  .quad 21
  .ascii "\346\264\236\347\274\272\345\260\221\346\234\237\346\234\233\347\261\273\345\236\213"
.Llit_213:
  .quad 18
  .ascii "\345\207\275\346\225\260\346\262\241\346\234\211\345\255\220\345\217\245"
.Llit_214:
  .quad 66
  .ascii "do \345\235\227\346\234\252\351\231\215\347\272\247\344\270\272 bind \345\272\224\347\224\250\345\260\261\350\277\233\345\205\245\347\262\276\345\214\226\357\274\210\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\357\274\211"
.Llit_215:
  .quad 30
  .ascii "\345\256\232\344\271\211\347\232\204\345\275\242\345\217\202\345\277\205\351\241\273\346\230\257\345\217\230\351\207\217"
.Llit_216:
  .quad 27
  .ascii "\345\256\232\344\271\211\347\232\204\345\275\242\345\217\202\345\244\232\344\272\216\347\255\276\345\220\215"
.Llit_217:
  .quad 56
  .ascii "data \345\243\260\346\230\216\347\232\204 kind \345\277\205\351\241\273\346\230\257\344\273\245 Type \347\273\223\345\260\276\347\232\204\347\256\255\345\244\264\351\223\276"
.Llit_218:
  .quad 51
  .ascii "\345\255\220\345\217\245\350\242\253\345\211\215\351\235\242\347\232\204\345\255\220\345\217\245\345\256\214\345\205\250\350\246\206\347\233\226\357\274\210\344\270\215\345\217\257\350\276\276\357\274\211"
.Llit_219:
  .quad 33
  .ascii "\345\255\220\345\217\245\347\232\204\346\250\241\345\274\217\345\244\232\344\272\216\345\207\275\346\225\260\345\205\203\346\225\260"
.Llit_220:
  .quad 27
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\345\277\205\351\241\273\345\234\250\346\234\200\345\220\216"
.Llit_221:
  .quad 54
  .ascii "\347\272\277\346\200\247\346\215\225\350\216\267\346\243\200\346\237\245\350\200\227\345\260\275\345\275\222\347\272\246\347\207\203\346\226\231\357\274\210\344\277\235\345\256\210\346\213\222\347\273\235\357\274\211"
.Llit_222:
  .quad 41
  .ascii "case \345\210\206\346\224\257\347\232\204\345\256\236\345\217\202\345\260\221\344\272\216\346\236\204\351\200\240\345\255\220\345\255\227\346\256\265"
.Llit_223:
  .quad 52
  .ascii "Bool \347\232\204 case \345\217\252\346\216\245\345\217\227 True\343\200\201False \346\210\226\345\217\230\351\207\217\346\250\241\345\274\217"
.Llit_224:
  .quad 0
  .ascii ""
.Llit_225:
  .quad 16
  .ascii "unify: expected "
.Llit_226:
  .quad 13
  .ascii "unify: found "
.Llit_227:
  .quad 25
  .ascii "not covered by any branch"
.Llit_228:
  .quad 2
  .ascii ", "
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCodeOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCodeOf:
  push rbp
  mov rbp, rsp
  sub rsp, 1664
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 111
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 111
  mov rax, [rbp-48]
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 110
  jne .L3
  .L1x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 110
  mov rax, [rbp-64]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-32], 109
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 109
  mov rax, [rbp-80]
  jmp .L6
  .L5:
  cmp qword ptr [rbp-32], 108
  jne .L7
  .L5x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 108
  mov rax, [rbp-96]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 107
  jne .L9
  .L7x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 107
  mov rax, [rbp-128]
  jmp .L10
  .L9:
  cmp qword ptr [rbp-32], 106
  jne .L11
  .L9x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 106
  mov rax, [rbp-144]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-32], 105
  jne .L13
  .L11x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 105
  mov rax, [rbp-160]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-32], 104
  jne .L15
  .L13x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 104
  mov rax, [rbp-176]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-32], 103
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 103
  mov rax, [rbp-192]
  jmp .L18
  .L17:
  cmp qword ptr [rbp-32], 102
  jne .L19
  .L17x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 102
  mov rax, [rbp-200]
  jmp .L20
  .L19:
  cmp qword ptr [rbp-32], 101
  jne .L21
  .L19x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 101
  mov rax, [rbp-208]
  jmp .L22
  .L21:
  cmp qword ptr [rbp-32], 100
  jne .L23
  .L21x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 100
  mov rax, [rbp-216]
  jmp .L24
  .L23:
  cmp qword ptr [rbp-32], 99
  jne .L25
  .L23x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 99
  mov rax, [rbp-224]
  jmp .L26
  .L25:
  cmp qword ptr [rbp-32], 98
  jne .L27
  .L25x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 98
  mov rax, [rbp-248]
  jmp .L28
  .L27:
  cmp qword ptr [rbp-32], 97
  jne .L29
  .L27x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 97
  mov rax, [rbp-272]
  jmp .L30
  .L29:
  cmp qword ptr [rbp-32], 96
  jne .L31
  .L29x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 96
  mov rax, [rbp-296]
  jmp .L32
  .L31:
  cmp qword ptr [rbp-32], 95
  jne .L33
  .L31x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 95
  mov rax, [rbp-320]
  jmp .L34
  .L33:
  cmp qword ptr [rbp-32], 94
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 94
  mov rax, [rbp-344]
  jmp .L36
  .L35:
  cmp qword ptr [rbp-32], 93
  jne .L37
  .L35x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 93
  mov rax, [rbp-368]
  jmp .L38
  .L37:
  cmp qword ptr [rbp-32], 92
  jne .L39
  .L37x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 92
  mov rax, [rbp-392]
  jmp .L40
  .L39:
  cmp qword ptr [rbp-32], 91
  jne .L41
  .L39x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 91
  mov rax, [rbp-416]
  jmp .L42
  .L41:
  cmp qword ptr [rbp-32], 90
  jne .L43
  .L41x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 90
  mov rax, [rbp-440]
  jmp .L44
  .L43:
  cmp qword ptr [rbp-32], 89
  jne .L45
  .L43x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 89
  mov rax, [rbp-464]
  jmp .L46
  .L45:
  cmp qword ptr [rbp-32], 88
  jne .L47
  .L45x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 88
  mov rax, [rbp-488]
  jmp .L48
  .L47:
  cmp qword ptr [rbp-32], 87
  jne .L49
  .L47x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 87
  mov rax, [rbp-512]
  jmp .L50
  .L49:
  cmp qword ptr [rbp-32], 86
  jne .L51
  .L49x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 86
  mov rax, [rbp-528]
  jmp .L52
  .L51:
  cmp qword ptr [rbp-32], 85
  jne .L53
  .L51x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 85
  mov rax, [rbp-552]
  jmp .L54
  .L53:
  cmp qword ptr [rbp-32], 84
  jne .L55
  .L53x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov qword ptr [rdx], 84
  mov rax, [rbp-576]
  jmp .L56
  .L55:
  cmp qword ptr [rbp-32], 83
  jne .L57
  .L55x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 83
  mov rax, [rbp-600]
  jmp .L58
  .L57:
  cmp qword ptr [rbp-32], 82
  jne .L59
  .L57x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 82
  mov rax, [rbp-624]
  jmp .L60
  .L59:
  cmp qword ptr [rbp-32], 81
  jne .L61
  .L59x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 81
  mov rax, [rbp-640]
  jmp .L62
  .L61:
  cmp qword ptr [rbp-32], 80
  jne .L63
  .L61x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx], 80
  mov rax, [rbp-656]
  jmp .L64
  .L63:
  cmp qword ptr [rbp-32], 79
  jne .L65
  .L63x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 79
  mov rax, [rbp-672]
  jmp .L66
  .L65:
  cmp qword ptr [rbp-32], 78
  jne .L67
  .L65x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 78
  mov rax, [rbp-688]
  jmp .L68
  .L67:
  cmp qword ptr [rbp-32], 77
  jne .L69
  .L67x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 77
  mov rax, [rbp-704]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-32], 76
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 76
  mov rax, [rbp-720]
  jmp .L72
  .L71:
  cmp qword ptr [rbp-32], 75
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 75
  mov rax, [rbp-736]
  jmp .L74
  .L73:
  cmp qword ptr [rbp-32], 74
  jne .L75
  .L73x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 74
  mov rax, [rbp-752]
  jmp .L76
  .L75:
  cmp qword ptr [rbp-32], 73
  jne .L77
  .L75x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 73
  mov rax, [rbp-768]
  jmp .L78
  .L77:
  cmp qword ptr [rbp-32], 72
  jne .L79
  .L77x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-784]
  mov qword ptr [rdx], 72
  mov rax, [rbp-784]
  jmp .L80
  .L79:
  cmp qword ptr [rbp-32], 71
  jne .L81
  .L79x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 71
  mov rax, [rbp-800]
  jmp .L82
  .L81:
  cmp qword ptr [rbp-32], 70
  jne .L83
  .L81x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-816]
  mov qword ptr [rdx], 70
  mov rax, [rbp-816]
  jmp .L84
  .L83:
  cmp qword ptr [rbp-32], 69
  jne .L85
  .L83x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx], 69
  mov rax, [rbp-832]
  jmp .L86
  .L85:
  cmp qword ptr [rbp-32], 68
  jne .L87
  .L85x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-848]
  mov qword ptr [rdx], 68
  mov rax, [rbp-848]
  jmp .L88
  .L87:
  cmp qword ptr [rbp-32], 67
  jne .L89
  .L87x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx], 67
  mov rax, [rbp-864]
  jmp .L90
  .L89:
  cmp qword ptr [rbp-32], 66
  jne .L91
  .L89x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-880]
  mov qword ptr [rdx], 66
  mov rax, [rbp-880]
  jmp .L92
  .L91:
  cmp qword ptr [rbp-32], 65
  jne .L93
  .L91x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 65
  mov rax, [rbp-896]
  jmp .L94
  .L93:
  cmp qword ptr [rbp-32], 64
  jne .L95
  .L93x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-912]
  mov qword ptr [rdx], 64
  mov rax, [rbp-912]
  jmp .L96
  .L95:
  cmp qword ptr [rbp-32], 63
  jne .L97
  .L95x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-928]
  mov qword ptr [rdx], 63
  mov rax, [rbp-928]
  jmp .L98
  .L97:
  cmp qword ptr [rbp-32], 62
  jne .L99
  .L97x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-944]
  mov qword ptr [rdx], 62
  mov rax, [rbp-944]
  jmp .L100
  .L99:
  cmp qword ptr [rbp-32], 61
  jne .L101
  .L99x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-960]
  mov qword ptr [rdx], 61
  mov rax, [rbp-960]
  jmp .L102
  .L101:
  cmp qword ptr [rbp-32], 60
  jne .L103
  .L101x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-976]
  mov qword ptr [rdx], 60
  mov rax, [rbp-976]
  jmp .L104
  .L103:
  cmp qword ptr [rbp-32], 59
  jne .L105
  .L103x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-992]
  mov qword ptr [rdx], 59
  mov rax, [rbp-992]
  jmp .L106
  .L105:
  cmp qword ptr [rbp-32], 58
  jne .L107
  .L105x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], 58
  mov rax, [rbp-1008]
  jmp .L108
  .L107:
  cmp qword ptr [rbp-32], 57
  jne .L109
  .L107x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-1024]
  mov qword ptr [rdx], 57
  mov rax, [rbp-1024]
  jmp .L110
  .L109:
  cmp qword ptr [rbp-32], 56
  jne .L111
  .L109x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], 56
  mov rax, [rbp-1040]
  jmp .L112
  .L111:
  cmp qword ptr [rbp-32], 55
  jne .L113
  .L111x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], 55
  mov rax, [rbp-1056]
  jmp .L114
  .L113:
  cmp qword ptr [rbp-32], 54
  jne .L115
  .L113x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1072]
  mov qword ptr [rdx], 54
  mov rax, [rbp-1072]
  jmp .L116
  .L115:
  cmp qword ptr [rbp-32], 53
  jne .L117
  .L115x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-1088]
  mov qword ptr [rdx], 53
  mov rax, [rbp-1088]
  jmp .L118
  .L117:
  cmp qword ptr [rbp-32], 52
  jne .L119
  .L117x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], 52
  mov rax, [rbp-1104]
  jmp .L120
  .L119:
  cmp qword ptr [rbp-32], 51
  jne .L121
  .L119x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-1120]
  mov qword ptr [rdx], 51
  mov rax, [rbp-1120]
  jmp .L122
  .L121:
  cmp qword ptr [rbp-32], 50
  jne .L123
  .L121x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], 50
  mov rax, [rbp-1136]
  jmp .L124
  .L123:
  cmp qword ptr [rbp-32], 49
  jne .L125
  .L123x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-1160]
  mov qword ptr [rdx], 49
  mov rax, [rbp-1160]
  jmp .L126
  .L125:
  cmp qword ptr [rbp-32], 48
  jne .L127
  .L125x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], 48
  mov rax, [rbp-1176]
  jmp .L128
  .L127:
  cmp qword ptr [rbp-32], 47
  jne .L129
  .L127x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], 47
  mov rax, [rbp-1192]
  jmp .L130
  .L129:
  cmp qword ptr [rbp-32], 46
  jne .L131
  .L129x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-1208]
  mov qword ptr [rdx], 46
  mov rax, [rbp-1208]
  jmp .L132
  .L131:
  cmp qword ptr [rbp-32], 45
  jne .L133
  .L131x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], 45
  mov rax, [rbp-1224]
  jmp .L134
  .L133:
  cmp qword ptr [rbp-32], 44
  jne .L135
  .L133x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, [rbp-1240]
  mov qword ptr [rdx], 44
  mov rax, [rbp-1240]
  jmp .L136
  .L135:
  cmp qword ptr [rbp-32], 43
  jne .L137
  .L135x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, [rbp-1256]
  mov qword ptr [rdx], 43
  mov rax, [rbp-1256]
  jmp .L138
  .L137:
  cmp qword ptr [rbp-32], 42
  jne .L139
  .L137x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-1272]
  mov qword ptr [rdx], 42
  mov rax, [rbp-1272]
  jmp .L140
  .L139:
  cmp qword ptr [rbp-32], 41
  jne .L141
  .L139x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-1288]
  mov qword ptr [rdx], 41
  mov rax, [rbp-1288]
  jmp .L142
  .L141:
  cmp qword ptr [rbp-32], 40
  jne .L143
  .L141x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-1304]
  mov qword ptr [rdx], 40
  mov rax, [rbp-1304]
  jmp .L144
  .L143:
  cmp qword ptr [rbp-32], 39
  jne .L145
  .L143x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], 39
  mov rax, [rbp-1320]
  jmp .L146
  .L145:
  cmp qword ptr [rbp-32], 38
  jne .L147
  .L145x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, [rbp-1336]
  mov qword ptr [rdx], 38
  mov rax, [rbp-1336]
  jmp .L148
  .L147:
  cmp qword ptr [rbp-32], 37
  jne .L149
  .L147x:
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, [rbp-1344]
  mov qword ptr [rdx], 37
  mov rax, [rbp-1344]
  jmp .L150
  .L149:
  cmp qword ptr [rbp-32], 36
  jne .L151
  .L149x:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1352]
  mov qword ptr [rdx], 36
  mov rax, [rbp-1352]
  jmp .L152
  .L151:
  cmp qword ptr [rbp-32], 35
  jne .L153
  .L151x:
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-1360]
  mov qword ptr [rdx], 35
  mov rax, [rbp-1360]
  jmp .L154
  .L153:
  cmp qword ptr [rbp-32], 34
  jne .L155
  .L153x:
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-1368]
  mov qword ptr [rdx], 34
  mov rax, [rbp-1368]
  jmp .L156
  .L155:
  cmp qword ptr [rbp-32], 33
  jne .L157
  .L155x:
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, [rbp-1376]
  mov qword ptr [rdx], 33
  mov rax, [rbp-1376]
  jmp .L158
  .L157:
  cmp qword ptr [rbp-32], 32
  jne .L159
  .L157x:
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, [rbp-1384]
  mov qword ptr [rdx], 32
  mov rax, [rbp-1384]
  jmp .L160
  .L159:
  cmp qword ptr [rbp-32], 31
  jne .L161
  .L159x:
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, [rbp-1392]
  mov qword ptr [rdx], 31
  mov rax, [rbp-1392]
  jmp .L162
  .L161:
  cmp qword ptr [rbp-32], 30
  jne .L163
  .L161x:
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-1400]
  mov qword ptr [rdx], 30
  mov rax, [rbp-1400]
  jmp .L164
  .L163:
  cmp qword ptr [rbp-32], 29
  jne .L165
  .L163x:
  call rt_alloc16
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-1408]
  mov qword ptr [rdx], 29
  mov rax, [rbp-1408]
  jmp .L166
  .L165:
  cmp qword ptr [rbp-32], 28
  jne .L167
  .L165x:
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], 28
  mov rax, [rbp-1416]
  jmp .L168
  .L167:
  cmp qword ptr [rbp-32], 27
  jne .L169
  .L167x:
  call rt_alloc16
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-1424]
  mov qword ptr [rdx], 27
  mov rax, [rbp-1424]
  jmp .L170
  .L169:
  cmp qword ptr [rbp-32], 26
  jne .L171
  .L169x:
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-1432]
  mov qword ptr [rdx], 26
  mov rax, [rbp-1432]
  jmp .L172
  .L171:
  cmp qword ptr [rbp-32], 25
  jne .L173
  .L171x:
  call rt_alloc16
  mov qword ptr [rbp-1440], rax
  mov rdx, [rbp-1440]
  mov qword ptr [rdx], 25
  mov rax, [rbp-1440]
  jmp .L174
  .L173:
  cmp qword ptr [rbp-32], 24
  jne .L175
  .L173x:
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, [rbp-1448]
  mov qword ptr [rdx], 24
  mov rax, [rbp-1448]
  jmp .L176
  .L175:
  cmp qword ptr [rbp-32], 23
  jne .L177
  .L175x:
  call rt_alloc16
  mov qword ptr [rbp-1456], rax
  mov rdx, [rbp-1456]
  mov qword ptr [rdx], 23
  mov rax, [rbp-1456]
  jmp .L178
  .L177:
  cmp qword ptr [rbp-32], 22
  jne .L179
  .L177x:
  call rt_alloc16
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-1464]
  mov qword ptr [rdx], 22
  mov rax, [rbp-1464]
  jmp .L180
  .L179:
  cmp qword ptr [rbp-32], 21
  jne .L181
  .L179x:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, [rbp-1472]
  mov qword ptr [rdx], 21
  mov rax, [rbp-1472]
  jmp .L182
  .L181:
  cmp qword ptr [rbp-32], 20
  jne .L183
  .L181x:
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, [rbp-1480]
  mov qword ptr [rdx], 20
  mov rax, [rbp-1480]
  jmp .L184
  .L183:
  cmp qword ptr [rbp-32], 19
  jne .L185
  .L183x:
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], 19
  mov rax, [rbp-1488]
  jmp .L186
  .L185:
  cmp qword ptr [rbp-32], 18
  jne .L187
  .L185x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], 18
  mov rax, [rbp-1496]
  jmp .L188
  .L187:
  cmp qword ptr [rbp-32], 17
  jne .L189
  .L187x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], 17
  mov rax, [rbp-1504]
  jmp .L190
  .L189:
  cmp qword ptr [rbp-32], 16
  jne .L191
  .L189x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], 16
  mov rax, [rbp-1512]
  jmp .L192
  .L191:
  cmp qword ptr [rbp-32], 15
  jne .L193
  .L191x:
  call rt_alloc16
  mov qword ptr [rbp-1520], rax
  mov rdx, [rbp-1520]
  mov qword ptr [rdx], 15
  mov rax, [rbp-1520]
  jmp .L194
  .L193:
  cmp qword ptr [rbp-32], 14
  jne .L195
  .L193x:
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, [rbp-1528]
  mov qword ptr [rdx], 14
  mov rax, [rbp-1528]
  jmp .L196
  .L195:
  cmp qword ptr [rbp-32], 13
  jne .L197
  .L195x:
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-1536]
  mov qword ptr [rdx], 13
  mov rax, [rbp-1536]
  jmp .L198
  .L197:
  cmp qword ptr [rbp-32], 12
  jne .L199
  .L197x:
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, [rbp-1544]
  mov qword ptr [rdx], 12
  mov rax, [rbp-1544]
  jmp .L200
  .L199:
  cmp qword ptr [rbp-32], 11
  jne .L201
  .L199x:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-1552]
  mov qword ptr [rdx], 11
  mov rax, [rbp-1552]
  jmp .L202
  .L201:
  cmp qword ptr [rbp-32], 10
  jne .L203
  .L201x:
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, [rbp-1560]
  mov qword ptr [rdx], 10
  mov rax, [rbp-1560]
  jmp .L204
  .L203:
  cmp qword ptr [rbp-32], 9
  jne .L205
  .L203x:
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, [rbp-1568]
  mov qword ptr [rdx], 9
  mov rax, [rbp-1568]
  jmp .L206
  .L205:
  cmp qword ptr [rbp-32], 8
  jne .L207
  .L205x:
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-1576]
  mov qword ptr [rdx], 8
  mov rax, [rbp-1576]
  jmp .L208
  .L207:
  cmp qword ptr [rbp-32], 7
  jne .L209
  .L207x:
  call rt_alloc16
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], 7
  mov rax, [rbp-1584]
  jmp .L210
  .L209:
  cmp qword ptr [rbp-32], 6
  jne .L211
  .L209x:
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, [rbp-1592]
  mov qword ptr [rdx], 6
  mov rax, [rbp-1592]
  jmp .L212
  .L211:
  cmp qword ptr [rbp-32], 5
  jne .L213
  .L211x:
  call rt_alloc16
  mov qword ptr [rbp-1600], rax
  mov rdx, [rbp-1600]
  mov qword ptr [rdx], 5
  mov rax, [rbp-1600]
  jmp .L214
  .L213:
  cmp qword ptr [rbp-32], 4
  jne .L215
  .L213x:
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-1608]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1608]
  jmp .L216
  .L215:
  cmp qword ptr [rbp-32], 3
  jne .L217
  .L215x:
  call rt_alloc16
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-1616]
  mov qword ptr [rdx], 3
  mov rax, [rbp-1616]
  jmp .L218
  .L217:
  cmp qword ptr [rbp-32], 2
  jne .L219
  .L217x:
  call rt_alloc16
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-1624]
  mov qword ptr [rdx], 2
  mov rax, [rbp-1624]
  jmp .L220
  .L219:
  cmp qword ptr [rbp-32], 1
  jne .L221
  .L219x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-1648]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  jmp .L222
  .L221:
  cmp qword ptr [rbp-32], 0
  jne .L223
  .L221x:
  call rt_alloc16
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-1656]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1656]
  jmp .L224
  .L223:
  call rt_trap_impossible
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
  .L194:
  .L192:
  .L190:
  .L188:
  .L186:
  .L184:
  .L182:
  .L180:
  .L178:
  .L176:
  .L174:
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L162:
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L132:
  .L130:
  .L128:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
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
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCode
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCode:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L225:
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Tc_x36_46_x36_TcCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L226
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCodeOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L228
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L228:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L229:
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTemplate
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTemplate:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L230:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 111
  jne .L231
  lea rax, [rip + .Llit_0]
  jmp .L232
  .L231:
  cmp qword ptr [rbp-32], 79
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_1]
  jmp .L234
  .L233:
  cmp qword ptr [rbp-32], 78
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_2]
  jmp .L236
  .L235:
  cmp qword ptr [rbp-32], 77
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_3]
  jmp .L238
  .L237:
  cmp qword ptr [rbp-32], 76
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_4]
  jmp .L240
  .L239:
  cmp qword ptr [rbp-32], 75
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_5]
  jmp .L242
  .L241:
  cmp qword ptr [rbp-32], 74
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_6]
  jmp .L244
  .L243:
  cmp qword ptr [rbp-32], 73
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_7]
  jmp .L246
  .L245:
  cmp qword ptr [rbp-32], 72
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_8]
  jmp .L248
  .L247:
  cmp qword ptr [rbp-32], 71
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_9]
  jmp .L250
  .L249:
  cmp qword ptr [rbp-32], 70
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_10]
  jmp .L252
  .L251:
  cmp qword ptr [rbp-32], 69
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_11]
  jmp .L254
  .L253:
  cmp qword ptr [rbp-32], 68
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_12]
  jmp .L256
  .L255:
  cmp qword ptr [rbp-32], 110
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_13]
  jmp .L258
  .L257:
  cmp qword ptr [rbp-32], 109
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_14]
  jmp .L260
  .L259:
  cmp qword ptr [rbp-32], 108
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_15]
  jmp .L262
  .L261:
  cmp qword ptr [rbp-32], 107
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_16]
  jmp .L264
  .L263:
  cmp qword ptr [rbp-32], 106
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_17]
  jmp .L266
  .L265:
  cmp qword ptr [rbp-32], 105
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_18]
  jmp .L268
  .L267:
  cmp qword ptr [rbp-32], 104
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_19]
  jmp .L270
  .L269:
  cmp qword ptr [rbp-32], 103
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_20]
  jmp .L272
  .L271:
  cmp qword ptr [rbp-32], 102
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_21]
  jmp .L274
  .L273:
  cmp qword ptr [rbp-32], 101
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_22]
  jmp .L276
  .L275:
  cmp qword ptr [rbp-32], 100
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_23]
  jmp .L278
  .L277:
  cmp qword ptr [rbp-32], 99
  jne .L279
  .L277x:
  lea rax, [rip + .Llit_24]
  jmp .L280
  .L279:
  cmp qword ptr [rbp-32], 98
  jne .L281
  .L279x:
  lea rax, [rip + .Llit_25]
  jmp .L282
  .L281:
  cmp qword ptr [rbp-32], 97
  jne .L283
  .L281x:
  lea rax, [rip + .Llit_26]
  jmp .L284
  .L283:
  cmp qword ptr [rbp-32], 96
  jne .L285
  .L283x:
  lea rax, [rip + .Llit_27]
  jmp .L286
  .L285:
  cmp qword ptr [rbp-32], 95
  jne .L287
  .L285x:
  lea rax, [rip + .Llit_28]
  jmp .L288
  .L287:
  cmp qword ptr [rbp-32], 94
  jne .L289
  .L287x:
  lea rax, [rip + .Llit_29]
  jmp .L290
  .L289:
  cmp qword ptr [rbp-32], 93
  jne .L291
  .L289x:
  lea rax, [rip + .Llit_30]
  jmp .L292
  .L291:
  cmp qword ptr [rbp-32], 92
  jne .L293
  .L291x:
  lea rax, [rip + .Llit_31]
  jmp .L294
  .L293:
  cmp qword ptr [rbp-32], 91
  jne .L295
  .L293x:
  lea rax, [rip + .Llit_32]
  jmp .L296
  .L295:
  cmp qword ptr [rbp-32], 90
  jne .L297
  .L295x:
  lea rax, [rip + .Llit_33]
  jmp .L298
  .L297:
  cmp qword ptr [rbp-32], 89
  jne .L299
  .L297x:
  lea rax, [rip + .Llit_34]
  jmp .L300
  .L299:
  cmp qword ptr [rbp-32], 88
  jne .L301
  .L299x:
  lea rax, [rip + .Llit_35]
  jmp .L302
  .L301:
  cmp qword ptr [rbp-32], 87
  jne .L303
  .L301x:
  lea rax, [rip + .Llit_36]
  jmp .L304
  .L303:
  cmp qword ptr [rbp-32], 86
  jne .L305
  .L303x:
  lea rax, [rip + .Llit_37]
  jmp .L306
  .L305:
  cmp qword ptr [rbp-32], 85
  jne .L307
  .L305x:
  lea rax, [rip + .Llit_38]
  jmp .L308
  .L307:
  cmp qword ptr [rbp-32], 84
  jne .L309
  .L307x:
  lea rax, [rip + .Llit_39]
  jmp .L310
  .L309:
  cmp qword ptr [rbp-32], 83
  jne .L311
  .L309x:
  lea rax, [rip + .Llit_40]
  jmp .L312
  .L311:
  cmp qword ptr [rbp-32], 82
  jne .L313
  .L311x:
  lea rax, [rip + .Llit_41]
  jmp .L314
  .L313:
  cmp qword ptr [rbp-32], 81
  jne .L315
  .L313x:
  lea rax, [rip + .Llit_42]
  jmp .L316
  .L315:
  cmp qword ptr [rbp-32], 80
  jne .L317
  .L315x:
  lea rax, [rip + .Llit_43]
  jmp .L318
  .L317:
  cmp qword ptr [rbp-32], 67
  jne .L319
  .L317x:
  lea rax, [rip + .Llit_44]
  jmp .L320
  .L319:
  cmp qword ptr [rbp-32], 66
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_45]
  jmp .L322
  .L321:
  cmp qword ptr [rbp-32], 65
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_46]
  jmp .L324
  .L323:
  cmp qword ptr [rbp-32], 64
  jne .L325
  .L323x:
  lea rax, [rip + .Llit_47]
  jmp .L326
  .L325:
  cmp qword ptr [rbp-32], 63
  jne .L327
  .L325x:
  lea rax, [rip + .Llit_48]
  jmp .L328
  .L327:
  cmp qword ptr [rbp-32], 62
  jne .L329
  .L327x:
  lea rax, [rip + .Llit_49]
  jmp .L330
  .L329:
  cmp qword ptr [rbp-32], 61
  jne .L331
  .L329x:
  lea rax, [rip + .Llit_50]
  jmp .L332
  .L331:
  cmp qword ptr [rbp-32], 60
  jne .L333
  .L331x:
  lea rax, [rip + .Llit_51]
  jmp .L334
  .L333:
  cmp qword ptr [rbp-32], 59
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_52]
  jmp .L336
  .L335:
  cmp qword ptr [rbp-32], 58
  jne .L337
  .L335x:
  lea rax, [rip + .Llit_53]
  jmp .L338
  .L337:
  cmp qword ptr [rbp-32], 57
  jne .L339
  .L337x:
  lea rax, [rip + .Llit_54]
  jmp .L340
  .L339:
  cmp qword ptr [rbp-32], 56
  jne .L341
  .L339x:
  lea rax, [rip + .Llit_55]
  jmp .L342
  .L341:
  cmp qword ptr [rbp-32], 55
  jne .L343
  .L341x:
  lea rax, [rip + .Llit_56]
  jmp .L344
  .L343:
  cmp qword ptr [rbp-32], 54
  jne .L345
  .L343x:
  lea rax, [rip + .Llit_57]
  jmp .L346
  .L345:
  cmp qword ptr [rbp-32], 53
  jne .L347
  .L345x:
  lea rax, [rip + .Llit_58]
  jmp .L348
  .L347:
  cmp qword ptr [rbp-32], 52
  jne .L349
  .L347x:
  lea rax, [rip + .Llit_59]
  jmp .L350
  .L349:
  cmp qword ptr [rbp-32], 51
  jne .L351
  .L349x:
  lea rax, [rip + .Llit_60]
  jmp .L352
  .L351:
  cmp qword ptr [rbp-32], 50
  jne .L353
  .L351x:
  lea rax, [rip + .Llit_61]
  jmp .L354
  .L353:
  cmp qword ptr [rbp-32], 49
  jne .L355
  .L353x:
  lea rax, [rip + .Llit_62]
  jmp .L356
  .L355:
  cmp qword ptr [rbp-32], 48
  jne .L357
  .L355x:
  lea rax, [rip + .Llit_63]
  jmp .L358
  .L357:
  cmp qword ptr [rbp-32], 47
  jne .L359
  .L357x:
  lea rax, [rip + .Llit_64]
  jmp .L360
  .L359:
  cmp qword ptr [rbp-32], 46
  jne .L361
  .L359x:
  lea rax, [rip + .Llit_65]
  jmp .L362
  .L361:
  cmp qword ptr [rbp-32], 45
  jne .L363
  .L361x:
  lea rax, [rip + .Llit_66]
  jmp .L364
  .L363:
  cmp qword ptr [rbp-32], 44
  jne .L365
  .L363x:
  lea rax, [rip + .Llit_67]
  jmp .L366
  .L365:
  cmp qword ptr [rbp-32], 43
  jne .L367
  .L365x:
  lea rax, [rip + .Llit_68]
  jmp .L368
  .L367:
  cmp qword ptr [rbp-32], 42
  jne .L369
  .L367x:
  lea rax, [rip + .Llit_69]
  jmp .L370
  .L369:
  cmp qword ptr [rbp-32], 41
  jne .L371
  .L369x:
  lea rax, [rip + .Llit_70]
  jmp .L372
  .L371:
  cmp qword ptr [rbp-32], 40
  jne .L373
  .L371x:
  lea rax, [rip + .Llit_71]
  jmp .L374
  .L373:
  cmp qword ptr [rbp-32], 5
  jne .L375
  .L373x:
  lea rax, [rip + .Llit_72]
  jmp .L376
  .L375:
  cmp qword ptr [rbp-32], 39
  jne .L377
  .L375x:
  lea rax, [rip + .Llit_73]
  jmp .L378
  .L377:
  cmp qword ptr [rbp-32], 38
  jne .L379
  .L377x:
  lea rax, [rip + .Llit_74]
  jmp .L380
  .L379:
  cmp qword ptr [rbp-32], 37
  jne .L381
  .L379x:
  lea rax, [rip + .Llit_75]
  jmp .L382
  .L381:
  cmp qword ptr [rbp-32], 36
  jne .L383
  .L381x:
  lea rax, [rip + .Llit_76]
  jmp .L384
  .L383:
  cmp qword ptr [rbp-32], 35
  jne .L385
  .L383x:
  lea rax, [rip + .Llit_77]
  jmp .L386
  .L385:
  cmp qword ptr [rbp-32], 34
  jne .L387
  .L385x:
  lea rax, [rip + .Llit_78]
  jmp .L388
  .L387:
  cmp qword ptr [rbp-32], 33
  jne .L389
  .L387x:
  lea rax, [rip + .Llit_79]
  jmp .L390
  .L389:
  cmp qword ptr [rbp-32], 32
  jne .L391
  .L389x:
  lea rax, [rip + .Llit_80]
  jmp .L392
  .L391:
  cmp qword ptr [rbp-32], 31
  jne .L393
  .L391x:
  lea rax, [rip + .Llit_81]
  jmp .L394
  .L393:
  cmp qword ptr [rbp-32], 30
  jne .L395
  .L393x:
  lea rax, [rip + .Llit_82]
  jmp .L396
  .L395:
  cmp qword ptr [rbp-32], 29
  jne .L397
  .L395x:
  lea rax, [rip + .Llit_83]
  jmp .L398
  .L397:
  cmp qword ptr [rbp-32], 28
  jne .L399
  .L397x:
  lea rax, [rip + .Llit_84]
  jmp .L400
  .L399:
  cmp qword ptr [rbp-32], 27
  jne .L401
  .L399x:
  lea rax, [rip + .Llit_85]
  jmp .L402
  .L401:
  cmp qword ptr [rbp-32], 26
  jne .L403
  .L401x:
  lea rax, [rip + .Llit_86]
  jmp .L404
  .L403:
  cmp qword ptr [rbp-32], 25
  jne .L405
  .L403x:
  lea rax, [rip + .Llit_87]
  jmp .L406
  .L405:
  cmp qword ptr [rbp-32], 24
  jne .L407
  .L405x:
  lea rax, [rip + .Llit_88]
  jmp .L408
  .L407:
  cmp qword ptr [rbp-32], 23
  jne .L409
  .L407x:
  lea rax, [rip + .Llit_89]
  jmp .L410
  .L409:
  cmp qword ptr [rbp-32], 22
  jne .L411
  .L409x:
  lea rax, [rip + .Llit_90]
  jmp .L412
  .L411:
  cmp qword ptr [rbp-32], 21
  jne .L413
  .L411x:
  lea rax, [rip + .Llit_91]
  jmp .L414
  .L413:
  cmp qword ptr [rbp-32], 20
  jne .L415
  .L413x:
  lea rax, [rip + .Llit_92]
  jmp .L416
  .L415:
  cmp qword ptr [rbp-32], 19
  jne .L417
  .L415x:
  lea rax, [rip + .Llit_93]
  jmp .L418
  .L417:
  cmp qword ptr [rbp-32], 18
  jne .L419
  .L417x:
  lea rax, [rip + .Llit_94]
  jmp .L420
  .L419:
  cmp qword ptr [rbp-32], 17
  jne .L421
  .L419x:
  lea rax, [rip + .Llit_95]
  jmp .L422
  .L421:
  cmp qword ptr [rbp-32], 16
  jne .L423
  .L421x:
  lea rax, [rip + .Llit_96]
  jmp .L424
  .L423:
  cmp qword ptr [rbp-32], 15
  jne .L425
  .L423x:
  lea rax, [rip + .Llit_97]
  jmp .L426
  .L425:
  cmp qword ptr [rbp-32], 14
  jne .L427
  .L425x:
  lea rax, [rip + .Llit_98]
  jmp .L428
  .L427:
  cmp qword ptr [rbp-32], 13
  jne .L429
  .L427x:
  lea rax, [rip + .Llit_99]
  jmp .L430
  .L429:
  cmp qword ptr [rbp-32], 12
  jne .L431
  .L429x:
  lea rax, [rip + .Llit_100]
  jmp .L432
  .L431:
  cmp qword ptr [rbp-32], 11
  jne .L433
  .L431x:
  lea rax, [rip + .Llit_101]
  jmp .L434
  .L433:
  cmp qword ptr [rbp-32], 10
  jne .L435
  .L433x:
  lea rax, [rip + .Llit_102]
  jmp .L436
  .L435:
  cmp qword ptr [rbp-32], 9
  jne .L437
  .L435x:
  lea rax, [rip + .Llit_103]
  jmp .L438
  .L437:
  cmp qword ptr [rbp-32], 8
  jne .L439
  .L437x:
  lea rax, [rip + .Llit_104]
  jmp .L440
  .L439:
  cmp qword ptr [rbp-32], 7
  jne .L441
  .L439x:
  lea rax, [rip + .Llit_105]
  jmp .L442
  .L441:
  cmp qword ptr [rbp-32], 6
  jne .L443
  .L441x:
  lea rax, [rip + .Llit_106]
  jmp .L444
  .L443:
  cmp qword ptr [rbp-32], 4
  jne .L445
  .L443x:
  lea rax, [rip + .Llit_107]
  jmp .L446
  .L445:
  cmp qword ptr [rbp-32], 3
  jne .L447
  .L445x:
  lea rax, [rip + .Llit_108]
  jmp .L448
  .L447:
  cmp qword ptr [rbp-32], 2
  jne .L449
  .L447x:
  lea rax, [rip + .Llit_109]
  jmp .L450
  .L449:
  cmp qword ptr [rbp-32], 1
  jne .L451
  .L449x:
  lea rax, [rip + .Llit_110]
  jmp .L452
  .L451:
  cmp qword ptr [rbp-32], 0
  jne .L453
  .L451x:
  lea rax, [rip + .Llit_111]
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L452:
  .L450:
  .L448:
  .L446:
  .L444:
  .L442:
  .L440:
  .L438:
  .L436:
  .L434:
  .L432:
  .L430:
  .L428:
  .L426:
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
  .L328:
  .L326:
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  .L314:
  .L312:
  .L310:
  .L308:
  .L306:
  .L304:
  .L302:
  .L300:
  .L298:
  .L296:
  .L294:
  .L292:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcDesc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcDesc:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L455:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 111
  jne .L456
  lea rax, [rip + .Llit_112]
  jmp .L457
  .L456:
  cmp qword ptr [rbp-32], 110
  jne .L458
  .L456x:
  lea rax, [rip + .Llit_113]
  jmp .L459
  .L458:
  cmp qword ptr [rbp-32], 109
  jne .L460
  .L458x:
  lea rax, [rip + .Llit_114]
  jmp .L461
  .L460:
  cmp qword ptr [rbp-32], 108
  jne .L462
  .L460x:
  lea rax, [rip + .Llit_115]
  jmp .L463
  .L462:
  cmp qword ptr [rbp-32], 107
  jne .L464
  .L462x:
  lea rax, [rip + .Llit_116]
  jmp .L465
  .L464:
  cmp qword ptr [rbp-32], 106
  jne .L466
  .L464x:
  lea rax, [rip + .Llit_117]
  jmp .L467
  .L466:
  cmp qword ptr [rbp-32], 105
  jne .L468
  .L466x:
  lea rax, [rip + .Llit_118]
  jmp .L469
  .L468:
  cmp qword ptr [rbp-32], 104
  jne .L470
  .L468x:
  lea rax, [rip + .Llit_119]
  jmp .L471
  .L470:
  cmp qword ptr [rbp-32], 103
  jne .L472
  .L470x:
  lea rax, [rip + .Llit_120]
  jmp .L473
  .L472:
  cmp qword ptr [rbp-32], 102
  jne .L474
  .L472x:
  lea rax, [rip + .Llit_121]
  jmp .L475
  .L474:
  cmp qword ptr [rbp-32], 101
  jne .L476
  .L474x:
  lea rax, [rip + .Llit_122]
  jmp .L477
  .L476:
  cmp qword ptr [rbp-32], 100
  jne .L478
  .L476x:
  lea rax, [rip + .Llit_123]
  jmp .L479
  .L478:
  cmp qword ptr [rbp-32], 99
  jne .L480
  .L478x:
  lea rax, [rip + .Llit_124]
  jmp .L481
  .L480:
  cmp qword ptr [rbp-32], 98
  jne .L482
  .L480x:
  lea rax, [rip + .Llit_125]
  jmp .L483
  .L482:
  cmp qword ptr [rbp-32], 97
  jne .L484
  .L482x:
  lea rax, [rip + .Llit_126]
  jmp .L485
  .L484:
  cmp qword ptr [rbp-32], 96
  jne .L486
  .L484x:
  lea rax, [rip + .Llit_127]
  jmp .L487
  .L486:
  cmp qword ptr [rbp-32], 95
  jne .L488
  .L486x:
  lea rax, [rip + .Llit_128]
  jmp .L489
  .L488:
  cmp qword ptr [rbp-32], 94
  jne .L490
  .L488x:
  lea rax, [rip + .Llit_129]
  jmp .L491
  .L490:
  cmp qword ptr [rbp-32], 93
  jne .L492
  .L490x:
  lea rax, [rip + .Llit_130]
  jmp .L493
  .L492:
  cmp qword ptr [rbp-32], 92
  jne .L494
  .L492x:
  lea rax, [rip + .Llit_131]
  jmp .L495
  .L494:
  cmp qword ptr [rbp-32], 91
  jne .L496
  .L494x:
  lea rax, [rip + .Llit_132]
  jmp .L497
  .L496:
  cmp qword ptr [rbp-32], 90
  jne .L498
  .L496x:
  lea rax, [rip + .Llit_133]
  jmp .L499
  .L498:
  cmp qword ptr [rbp-32], 89
  jne .L500
  .L498x:
  lea rax, [rip + .Llit_134]
  jmp .L501
  .L500:
  cmp qword ptr [rbp-32], 88
  jne .L502
  .L500x:
  lea rax, [rip + .Llit_135]
  jmp .L503
  .L502:
  cmp qword ptr [rbp-32], 87
  jne .L504
  .L502x:
  lea rax, [rip + .Llit_136]
  jmp .L505
  .L504:
  cmp qword ptr [rbp-32], 86
  jne .L506
  .L504x:
  lea rax, [rip + .Llit_137]
  jmp .L507
  .L506:
  cmp qword ptr [rbp-32], 85
  jne .L508
  .L506x:
  lea rax, [rip + .Llit_138]
  jmp .L509
  .L508:
  cmp qword ptr [rbp-32], 84
  jne .L510
  .L508x:
  lea rax, [rip + .Llit_139]
  jmp .L511
  .L510:
  cmp qword ptr [rbp-32], 83
  jne .L512
  .L510x:
  lea rax, [rip + .Llit_140]
  jmp .L513
  .L512:
  cmp qword ptr [rbp-32], 82
  jne .L514
  .L512x:
  lea rax, [rip + .Llit_141]
  jmp .L515
  .L514:
  cmp qword ptr [rbp-32], 81
  jne .L516
  .L514x:
  lea rax, [rip + .Llit_142]
  jmp .L517
  .L516:
  cmp qword ptr [rbp-32], 80
  jne .L518
  .L516x:
  lea rax, [rip + .Llit_143]
  jmp .L519
  .L518:
  cmp qword ptr [rbp-32], 79
  jne .L520
  .L518x:
  lea rax, [rip + .Llit_144]
  jmp .L521
  .L520:
  cmp qword ptr [rbp-32], 78
  jne .L522
  .L520x:
  lea rax, [rip + .Llit_145]
  jmp .L523
  .L522:
  cmp qword ptr [rbp-32], 77
  jne .L524
  .L522x:
  lea rax, [rip + .Llit_146]
  jmp .L525
  .L524:
  cmp qword ptr [rbp-32], 76
  jne .L526
  .L524x:
  lea rax, [rip + .Llit_147]
  jmp .L527
  .L526:
  cmp qword ptr [rbp-32], 75
  jne .L528
  .L526x:
  lea rax, [rip + .Llit_148]
  jmp .L529
  .L528:
  cmp qword ptr [rbp-32], 74
  jne .L530
  .L528x:
  lea rax, [rip + .Llit_149]
  jmp .L531
  .L530:
  cmp qword ptr [rbp-32], 73
  jne .L532
  .L530x:
  lea rax, [rip + .Llit_150]
  jmp .L533
  .L532:
  cmp qword ptr [rbp-32], 72
  jne .L534
  .L532x:
  lea rax, [rip + .Llit_151]
  jmp .L535
  .L534:
  cmp qword ptr [rbp-32], 71
  jne .L536
  .L534x:
  lea rax, [rip + .Llit_152]
  jmp .L537
  .L536:
  cmp qword ptr [rbp-32], 70
  jne .L538
  .L536x:
  lea rax, [rip + .Llit_153]
  jmp .L539
  .L538:
  cmp qword ptr [rbp-32], 69
  jne .L540
  .L538x:
  lea rax, [rip + .Llit_154]
  jmp .L541
  .L540:
  cmp qword ptr [rbp-32], 68
  jne .L542
  .L540x:
  lea rax, [rip + .Llit_155]
  jmp .L543
  .L542:
  cmp qword ptr [rbp-32], 67
  jne .L544
  .L542x:
  lea rax, [rip + .Llit_156]
  jmp .L545
  .L544:
  cmp qword ptr [rbp-32], 66
  jne .L546
  .L544x:
  lea rax, [rip + .Llit_157]
  jmp .L547
  .L546:
  cmp qword ptr [rbp-32], 65
  jne .L548
  .L546x:
  lea rax, [rip + .Llit_158]
  jmp .L549
  .L548:
  cmp qword ptr [rbp-32], 64
  jne .L550
  .L548x:
  lea rax, [rip + .Llit_159]
  jmp .L551
  .L550:
  cmp qword ptr [rbp-32], 63
  jne .L552
  .L550x:
  lea rax, [rip + .Llit_160]
  jmp .L553
  .L552:
  cmp qword ptr [rbp-32], 62
  jne .L554
  .L552x:
  lea rax, [rip + .Llit_161]
  jmp .L555
  .L554:
  cmp qword ptr [rbp-32], 61
  jne .L556
  .L554x:
  lea rax, [rip + .Llit_162]
  jmp .L557
  .L556:
  cmp qword ptr [rbp-32], 60
  jne .L558
  .L556x:
  lea rax, [rip + .Llit_163]
  jmp .L559
  .L558:
  cmp qword ptr [rbp-32], 59
  jne .L560
  .L558x:
  lea rax, [rip + .Llit_164]
  jmp .L561
  .L560:
  cmp qword ptr [rbp-32], 58
  jne .L562
  .L560x:
  lea rax, [rip + .Llit_165]
  jmp .L563
  .L562:
  cmp qword ptr [rbp-32], 57
  jne .L564
  .L562x:
  lea rax, [rip + .Llit_166]
  jmp .L565
  .L564:
  cmp qword ptr [rbp-32], 56
  jne .L566
  .L564x:
  lea rax, [rip + .Llit_167]
  jmp .L567
  .L566:
  cmp qword ptr [rbp-32], 55
  jne .L568
  .L566x:
  lea rax, [rip + .Llit_168]
  jmp .L569
  .L568:
  cmp qword ptr [rbp-32], 54
  jne .L570
  .L568x:
  lea rax, [rip + .Llit_169]
  jmp .L571
  .L570:
  cmp qword ptr [rbp-32], 53
  jne .L572
  .L570x:
  lea rax, [rip + .Llit_170]
  jmp .L573
  .L572:
  cmp qword ptr [rbp-32], 52
  jne .L574
  .L572x:
  lea rax, [rip + .Llit_171]
  jmp .L575
  .L574:
  cmp qword ptr [rbp-32], 51
  jne .L576
  .L574x:
  lea rax, [rip + .Llit_172]
  jmp .L577
  .L576:
  cmp qword ptr [rbp-32], 50
  jne .L578
  .L576x:
  lea rax, [rip + .Llit_173]
  jmp .L579
  .L578:
  cmp qword ptr [rbp-32], 49
  jne .L580
  .L578x:
  lea rax, [rip + .Llit_174]
  jmp .L581
  .L580:
  cmp qword ptr [rbp-32], 48
  jne .L582
  .L580x:
  lea rax, [rip + .Llit_175]
  jmp .L583
  .L582:
  cmp qword ptr [rbp-32], 47
  jne .L584
  .L582x:
  lea rax, [rip + .Llit_176]
  jmp .L585
  .L584:
  cmp qword ptr [rbp-32], 46
  jne .L586
  .L584x:
  lea rax, [rip + .Llit_177]
  jmp .L587
  .L586:
  cmp qword ptr [rbp-32], 45
  jne .L588
  .L586x:
  lea rax, [rip + .Llit_178]
  jmp .L589
  .L588:
  cmp qword ptr [rbp-32], 44
  jne .L590
  .L588x:
  lea rax, [rip + .Llit_179]
  jmp .L591
  .L590:
  cmp qword ptr [rbp-32], 43
  jne .L592
  .L590x:
  lea rax, [rip + .Llit_180]
  jmp .L593
  .L592:
  cmp qword ptr [rbp-32], 42
  jne .L594
  .L592x:
  lea rax, [rip + .Llit_181]
  jmp .L595
  .L594:
  cmp qword ptr [rbp-32], 41
  jne .L596
  .L594x:
  lea rax, [rip + .Llit_182]
  jmp .L597
  .L596:
  cmp qword ptr [rbp-32], 40
  jne .L598
  .L596x:
  lea rax, [rip + .Llit_183]
  jmp .L599
  .L598:
  cmp qword ptr [rbp-32], 39
  jne .L600
  .L598x:
  lea rax, [rip + .Llit_184]
  jmp .L601
  .L600:
  cmp qword ptr [rbp-32], 38
  jne .L602
  .L600x:
  lea rax, [rip + .Llit_185]
  jmp .L603
  .L602:
  cmp qword ptr [rbp-32], 37
  jne .L604
  .L602x:
  lea rax, [rip + .Llit_186]
  jmp .L605
  .L604:
  cmp qword ptr [rbp-32], 36
  jne .L606
  .L604x:
  lea rax, [rip + .Llit_187]
  jmp .L607
  .L606:
  cmp qword ptr [rbp-32], 35
  jne .L608
  .L606x:
  lea rax, [rip + .Llit_188]
  jmp .L609
  .L608:
  cmp qword ptr [rbp-32], 34
  jne .L610
  .L608x:
  lea rax, [rip + .Llit_189]
  jmp .L611
  .L610:
  cmp qword ptr [rbp-32], 33
  jne .L612
  .L610x:
  lea rax, [rip + .Llit_190]
  jmp .L613
  .L612:
  cmp qword ptr [rbp-32], 32
  jne .L614
  .L612x:
  lea rax, [rip + .Llit_191]
  jmp .L615
  .L614:
  cmp qword ptr [rbp-32], 31
  jne .L616
  .L614x:
  lea rax, [rip + .Llit_192]
  jmp .L617
  .L616:
  cmp qword ptr [rbp-32], 30
  jne .L618
  .L616x:
  lea rax, [rip + .Llit_193]
  jmp .L619
  .L618:
  cmp qword ptr [rbp-32], 29
  jne .L620
  .L618x:
  lea rax, [rip + .Llit_194]
  jmp .L621
  .L620:
  cmp qword ptr [rbp-32], 28
  jne .L622
  .L620x:
  lea rax, [rip + .Llit_195]
  jmp .L623
  .L622:
  cmp qword ptr [rbp-32], 27
  jne .L624
  .L622x:
  lea rax, [rip + .Llit_196]
  jmp .L625
  .L624:
  cmp qword ptr [rbp-32], 26
  jne .L626
  .L624x:
  lea rax, [rip + .Llit_197]
  jmp .L627
  .L626:
  cmp qword ptr [rbp-32], 25
  jne .L628
  .L626x:
  lea rax, [rip + .Llit_198]
  jmp .L629
  .L628:
  cmp qword ptr [rbp-32], 24
  jne .L630
  .L628x:
  lea rax, [rip + .Llit_199]
  jmp .L631
  .L630:
  cmp qword ptr [rbp-32], 23
  jne .L632
  .L630x:
  lea rax, [rip + .Llit_200]
  jmp .L633
  .L632:
  cmp qword ptr [rbp-32], 22
  jne .L634
  .L632x:
  lea rax, [rip + .Llit_201]
  jmp .L635
  .L634:
  cmp qword ptr [rbp-32], 21
  jne .L636
  .L634x:
  lea rax, [rip + .Llit_202]
  jmp .L637
  .L636:
  cmp qword ptr [rbp-32], 20
  jne .L638
  .L636x:
  lea rax, [rip + .Llit_203]
  jmp .L639
  .L638:
  cmp qword ptr [rbp-32], 19
  jne .L640
  .L638x:
  lea rax, [rip + .Llit_204]
  jmp .L641
  .L640:
  cmp qword ptr [rbp-32], 18
  jne .L642
  .L640x:
  lea rax, [rip + .Llit_205]
  jmp .L643
  .L642:
  cmp qword ptr [rbp-32], 17
  jne .L644
  .L642x:
  lea rax, [rip + .Llit_206]
  jmp .L645
  .L644:
  cmp qword ptr [rbp-32], 16
  jne .L646
  .L644x:
  lea rax, [rip + .Llit_207]
  jmp .L647
  .L646:
  cmp qword ptr [rbp-32], 15
  jne .L648
  .L646x:
  lea rax, [rip + .Llit_208]
  jmp .L649
  .L648:
  cmp qword ptr [rbp-32], 14
  jne .L650
  .L648x:
  lea rax, [rip + .Llit_209]
  jmp .L651
  .L650:
  cmp qword ptr [rbp-32], 13
  jne .L652
  .L650x:
  lea rax, [rip + .Llit_210]
  jmp .L653
  .L652:
  cmp qword ptr [rbp-32], 12
  jne .L654
  .L652x:
  lea rax, [rip + .Llit_211]
  jmp .L655
  .L654:
  cmp qword ptr [rbp-32], 11
  jne .L656
  .L654x:
  lea rax, [rip + .Llit_212]
  jmp .L657
  .L656:
  cmp qword ptr [rbp-32], 10
  jne .L658
  .L656x:
  lea rax, [rip + .Llit_213]
  jmp .L659
  .L658:
  cmp qword ptr [rbp-32], 9
  jne .L660
  .L658x:
  lea rax, [rip + .Llit_214]
  jmp .L661
  .L660:
  cmp qword ptr [rbp-32], 8
  jne .L662
  .L660x:
  lea rax, [rip + .Llit_215]
  jmp .L663
  .L662:
  cmp qword ptr [rbp-32], 7
  jne .L664
  .L662x:
  lea rax, [rip + .Llit_216]
  jmp .L665
  .L664:
  cmp qword ptr [rbp-32], 6
  jne .L666
  .L664x:
  lea rax, [rip + .Llit_217]
  jmp .L667
  .L666:
  cmp qword ptr [rbp-32], 5
  jne .L668
  .L666x:
  lea rax, [rip + .Llit_218]
  jmp .L669
  .L668:
  cmp qword ptr [rbp-32], 4
  jne .L670
  .L668x:
  lea rax, [rip + .Llit_219]
  jmp .L671
  .L670:
  cmp qword ptr [rbp-32], 3
  jne .L672
  .L670x:
  lea rax, [rip + .Llit_220]
  jmp .L673
  .L672:
  cmp qword ptr [rbp-32], 2
  jne .L674
  .L672x:
  lea rax, [rip + .Llit_221]
  jmp .L675
  .L674:
  cmp qword ptr [rbp-32], 1
  jne .L676
  .L674x:
  lea rax, [rip + .Llit_222]
  jmp .L677
  .L676:
  cmp qword ptr [rbp-32], 0
  jne .L678
  .L676x:
  lea rax, [rip + .Llit_223]
  jmp .L679
  .L678:
  call rt_trap_impossible
  .L679:
  .L677:
  .L675:
  .L673:
  .L671:
  .L669:
  .L667:
  .L665:
  .L663:
  .L661:
  .L659:
  .L657:
  .L655:
  .L653:
  .L651:
  .L649:
  .L647:
  .L645:
  .L643:
  .L641:
  .L639:
  .L637:
  .L635:
  .L633:
  .L631:
  .L629:
  .L627:
  .L625:
  .L623:
  .L621:
  .L619:
  .L617:
  .L615:
  .L613:
  .L611:
  .L609:
  .L607:
  .L605:
  .L603:
  .L601:
  .L599:
  .L597:
  .L595:
  .L593:
  .L591:
  .L589:
  .L587:
  .L585:
  .L583:
  .L581:
  .L579:
  .L577:
  .L575:
  .L573:
  .L571:
  .L569:
  .L567:
  .L565:
  .L563:
  .L561:
  .L559:
  .L557:
  .L555:
  .L553:
  .L551:
  .L549:
  .L547:
  .L545:
  .L543:
  .L541:
  .L539:
  .L537:
  .L535:
  .L533:
  .L531:
  .L529:
  .L527:
  .L525:
  .L523:
  .L521:
  .L519:
  .L517:
  .L515:
  .L513:
  .L511:
  .L509:
  .L507:
  .L505:
  .L503:
  .L501:
  .L499:
  .L497:
  .L495:
  .L493:
  .L491:
  .L489:
  .L487:
  .L485:
  .L483:
  .L481:
  .L479:
  .L477:
  .L475:
  .L473:
  .L471:
  .L469:
  .L467:
  .L465:
  .L463:
  .L461:
  .L459:
  .L457:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_allTcCodes
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_allTcCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Tc_x36_46_x36_TcCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L680
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L681
  .L680:
  call rt_trap_impossible
  .L681:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcAll_lam682
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcAll_lam682:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Tc_x36_46_x36_TcCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L683
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L685
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L686
  .L685:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L686:
  jmp .L684
  .L683:
  call rt_trap_impossible
  .L684:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTemplate
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcDesc
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcAll
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcAll_lam682_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_allTcCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L687:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCodeOf
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 4
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Tc_x36_46_x36_TcCode]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L688
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L690
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L691
  .L690:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L691:
  jmp .L689
  .L688:
  call rt_trap_impossible
  .L689:
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTemplate
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Vec_x46_vecToList
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  call rt_strSubstTemplate
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-128]
  mov r8, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Common_x46_mkDiag
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L692:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_224]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr0
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr0:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L693:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L694:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L695:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr0NoLoc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr0NoLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L696:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1NoLoc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1NoLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L697:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2NoLoc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2NoLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L698:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTypeMismatch
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTypeMismatch:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L699:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 5
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_225]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 5
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_226]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 96
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-312], rax
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withTrace
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-376]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withTrace
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-384]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Common_x46_withDiagSpan
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-392]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withField
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-400]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withField
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTypeMismatchNoLoc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcTypeMismatchNoLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L700:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 5
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_225]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 5
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_226]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 96
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-344]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withTrace
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withTrace
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withField
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-376]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withField
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr3
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr3:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L701:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_coverageCandidate
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_coverageCandidate:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L702:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_227]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_coverageCandidate
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_coverageCandidate:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_coverageCandidate
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCoverageMissing
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCoverageMissing:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L703:
  lea rax, [rip + .Llit_228]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_String_x46__interleave
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call rt_strConcatMany
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_coverageCandidate_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 3
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 62
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcMsg
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Common_x46_withDiagSpan
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withField
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
