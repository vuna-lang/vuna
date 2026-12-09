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
  .quad 52
  .ascii "field <0> of non-linear family <1> has a linear type"
.Llit_5:
  .quad 66
  .ascii "non-linear type constructor <0> cannot contain a linear value type"
.Llit_6:
  .quad 50
  .ascii "lambda <0> captures a linear value that may escape"
.Llit_7:
  .quad 64
  .ascii "top-level <0> has a linear type (linear values cannot be global)"
.Llit_8:
  .quad 62
  .ascii "linear value <0> can be bound or passed only at multiplicity 1"
.Llit_9:
  .quad 57
  .ascii "binder <0> has a linear type (its multiplicity must be 1)"
.Llit_10:
  .quad 65
  .ascii "binder <0> has a type-level domain, so its multiplicity must be 0"
.Llit_11:
  .quad 44
  .ascii "implicit binder <0> must have multiplicity 0"
.Llit_12:
  .quad 53
  .ascii "binder <0> has multiplicity 0 (it is used at runtime)"
.Llit_13:
  .quad 81
  .ascii "affine binder <0> may be used at most once at runtime (it is used more than once)"
.Llit_14:
  .quad 86
  .ascii "linear binder <0> must be used exactly once at runtime (it is used on only some paths)"
.Llit_15:
  .quad 82
  .ascii "linear binder <0> must be used exactly once at runtime (it is used more than once)"
.Llit_16:
  .quad 73
  .ascii "linear binder <0> must be used exactly once at runtime (it is never used)"
.Llit_17:
  .quad 82
  .ascii "cannot derive <0>: type must have no type parameters and only nullary constructors"
.Llit_18:
  .quad 97
  .ascii "cannot derive <0> (supported: Show, Eq, Ord, Hashable, FromString, FromInt, FromFloat, Enumerate)"
.Llit_19:
  .quad 57
  .ascii "cannot derive <0>: type must have exactly one constructor"
.Llit_20:
  .quad 51
  .ascii "cannot derive <0>: field type must be <1> (got <2>)"
.Llit_21:
  .quad 58
  .ascii "cannot derive <0>: constructor must have exactly one field"
.Llit_22:
  .quad 19
  .ascii "unknown record: <0>"
.Llit_23:
  .quad 17
  .ascii "unknown field <0>"
.Llit_24:
  .quad 17
  .ascii "missing field <0>"
.Llit_25:
  .quad 15
  .ascii "duplicate field"
.Llit_26:
  .quad 56
  .ascii "newtype requires exactly one non-recursive runtime field"
.Llit_27:
  .quad 58
  .ascii "deriving via field is only allowed on newtype declarations"
.Llit_28:
  .quad 70
  .ascii "deriving via field requires a zero-cost single-field wrapper (newtype)"
.Llit_29:
  .quad 79
  .ascii "where binding <0> needs a type signature (write <1> : <type> before the clause)"
.Llit_30:
  .quad 37
  .ascii "type mismatch: case branch <0> vs <1>"
.Llit_31:
  .quad 36
  .ascii "type mismatch: expected <0>, got <1>"
.Llit_32:
  .quad 29
  .ascii "unsolved metavariable ?<0><1>"
.Llit_33:
  .quad 35
  .ascii "unknown constructor <0> in case <1>"
.Llit_34:
  .quad 50
  .ascii "<0> is only defined for Int and String (found <1>)"
.Llit_35:
  .quad 50
  .ascii "<0> is not defined for <1> (Ord instance required)"
.Llit_36:
  .quad 32
  .ascii "<0> is not a method of class <1>"
.Llit_37:
  .quad 45
  .ascii "constructor <0> is not strictly positive: <1>"
.Llit_38:
  .quad 55
  .ascii "constructor <0> has the wrong number of indices for <1>"
.Llit_39:
  .quad 20
  .ascii "constructor <0>: <1>"
.Llit_40:
  .quad 35
  .ascii "constructor <0> does not return <1>"
.Llit_41:
  .quad 52
  .ascii "expected a type (got <0> applied to these arguments)"
.Llit_42:
  .quad 87
  .ascii "all handle clauses must use constructors of the same operation family (got <0> and <1>)"
.Llit_43:
  .quad 44
  .ascii "ambiguous instance for <0> (candidates: <1>)"
.Llit_44:
  .quad 36
  .ascii "ambiguous name <0> (candidates: <1>)"
.Llit_45:
  .quad 43
  .ascii "ambiguous constructor <0> (candidates: <1>)"
.Llit_46:
  .quad 152
  .ascii "effect syntax (perform / handle) supports only op families indexed by their result type (<Op> : params -> Type -> Type with type-valued params); got <0>"
.Llit_47:
  .quad 74
  .ascii "cannot find the op family for <0> (expected <Op> : params -> Type -> Type)"
.Llit_48:
  .quad 90
  .ascii "cannot infer a type for this expression without an annotation (unsolved metavariable ?<0>)"
.Llit_49:
  .quad 17
  .ascii "unsolved hole <0>"
.Llit_50:
  .quad 16
  .ascii "unknown name <0>"
.Llit_51:
  .quad 48
  .ascii "unknown class <0> in instance head or constraint"
.Llit_52:
  .quad 35
  .ascii "signature for <0> has no definition"
.Llit_53:
  .quad 35
  .ascii "case is not exhaustive: missing <0>"
.Llit_54:
  .quad 140
  .ascii "template interpolation needs an Interp or Show instance for <0> (derive Show, define instance Interp <0>, or convert with show / strFromInt)"
.Llit_55:
  .quad 83
  .ascii "instance search gave up on <0>: recursion budget exhausted (not a missing instance)"
.Llit_56:
  .quad 25
  .ascii "no instance found for <0>"
.Llit_57:
  .quad 31
  .ascii "<0> needs exactly two arguments"
.Llit_58:
  .quad 72
  .ascii "instance declares method <0> more than once (same method, two spellings)"
.Llit_59:
  .quad 31
  .ascii "instance has unknown method <0>"
.Llit_60:
  .quad 109
  .ascii "cannot use == or /= on values of type <0> without an Eq instance (derive Eq or bring the Eq class into scope)"
.Llit_61:
  .quad 25
  .ascii "expected a type (got <0>)"
.Llit_62:
  .quad 33
  .ascii "expected a type signature for <0>"
.Llit_63:
  .quad 27
  .ascii "duplicate signature for <0>"
.Llit_64:
  .quad 24
  .ascii "overlapping instance <0>"
.Llit_65:
  .quad 45
  .ascii "instance <0> requires superclass instance <1>"
.Llit_66:
  .quad 41
  .ascii "instance context cannot be satisfied: <0>"
.Llit_67:
  .quad 22
  .ascii "duplicate instance <0>"
.Llit_68:
  .quad 68
  .ascii "type mismatch: case branch <0> binds a different number of variables"
.Llit_69:
  .quad 45
  .ascii "cannot solve metavariable ?<0> (occurs check)"
.Llit_70:
  .quad 43
  .ascii "cannot solve higher-order metavariable ?<0>"
.Llit_71:
  .quad 64
  .ascii "cannot solve metavariable ?<0> (solution would escape its scope)"
.Llit_72:
  .quad 27
  .ascii "cannot redefine builtin <0>"
.Llit_73:
  .quad 86
  .ascii "termination analysis gave up on <0>: budget exhausted (not a proof of non-termination)"
.Llit_74:
  .quad 31
  .ascii "cannot prove termination of <0>"
.Llit_75:
  .quad 79
  .ascii "clause is unreachable: the earlier clauses already match every value it matches"
.Llit_76:
  .quad 49
  .ascii "branch for constructor <0> has too many arguments"
.Llit_77:
  .quad 34
  .ascii "axiom <0> cannot have a definition"
.Llit_78:
  .quad 35
  .ascii "universe level must be non-negative"
.Llit_79:
  .quad 53
  .ascii "type mismatch: constructor arguments differ in length"
.Llit_80:
  .quad 45
  .ascii "type mismatch: case branches differ in number"
.Llit_81:
  .quad 51
  .ascii "Type needs exactly one non-negative level (or none)"
.Llit_82:
  .quad 35
  .ascii "too many arguments (not a function)"
.Llit_83:
  .quad 75
  .ascii "record literal reached elaboration without being lowered to its constructor"
.Llit_84:
  .quad 40
  .ascii "pattern matrix recursion ran out of fuel"
.Llit_85:
  .quad 39
  .ascii "case supports only constructor patterns"
.Llit_86:
  .quad 41
  .ascii "case scrutinee is not an inductive family"
.Llit_87:
  .quad 56
  .ascii "Nat literal is out of range (max is 4611686018427387903)"
.Llit_88:
  .quad 44
  .ascii "nested patterns must be constructor patterns"
.Llit_89:
  .quad 58
  .ascii "lambda has more parameters than the expected function type"
.Llit_90:
  .quad 53
  .ascii "cannot infer the type of a lambda without a signature"
.Llit_91:
  .quad 18
  .ascii "invalid arrow type"
.Llit_92:
  .quad 62
  .ascii "case on Int / String accepts only literal or variable patterns"
.Llit_93:
  .quad 65
  .ascii "case on Int / String needs a variable or wildcard fallback branch"
.Llit_94:
  .quad 61
  .ascii "the @ override requires an implicit String instance parameter"
.Llit_95:
  .quad 40
  .ascii "classes must have at least one parameter"
.Llit_96:
  .quad 60
  .ascii "orphan instance: declare it in the class or head type module"
.Llit_97:
  .quad 49
  .ascii "instance is missing a class method implementation"
.Llit_98:
  .quad 63
  .ascii "constraint must be a class application (e.g. Eq a, Convert a b)"
.Llit_99:
  .quad 57
  .ascii "instance head must be a class application (e.g. Show Int)"
.Llit_100:
  .quad 43
  .ascii "index unification ran out of reduction fuel"
.Llit_101:
  .quad 58
  .ascii "branch is impossible (index constraints are unsatisfiable)"
.Llit_102:
  .quad 69
  .ascii "branch is impossible (its context contains an empty inductive family)"
.Llit_103:
  .quad 55
  .ascii "implicit parameters must be types or inductive families"
.Llit_104:
  .quad 56
  .ascii "cannot infer the type of a hole without an expected type"
.Llit_105:
  .quad 23
  .ascii "function has no clauses"
.Llit_106:
  .quad 64
  .ascii "do block must be lowered to bind applications before elaboration"
.Llit_107:
  .quad 39
  .ascii "definition parameters must be variables"
.Llit_108:
  .quad 49
  .ascii "definition has more parameters than its signature"
.Llit_109:
  .quad 62
  .ascii "data declaration kind must be a chain of arrows ending in Type"
.Llit_110:
  .quad 48
  .ascii "clause has more patterns than the function arity"
.Llit_111:
  .quad 31
  .ascii "catch-all branch must come last"
.Llit_112:
  .quad 80
  .ascii "linear capture check ran out of reduction fuel (program rejected conservatively)"
.Llit_113:
  .quad 54
  .ascii "case branch for constructor <0> is missing fields: <1>"
.Llit_114:
  .quad 59
  .ascii "case on Bool accepts only True, False, or variable patterns"
.Llit_115:
  .quad 96
  .ascii "\345\205\245\345\217\243\350\241\214\351\207\214\347\232\204\345\206\205\345\273\272\345\256\277\344\270\273\346\225\210\345\272\224\347\224\250\344\272\206\351\235\236 default \347\232\204\345\256\236\344\276\213\345\220\215\357\274\210entry \345\217\252\351\242\204\350\243\205\351\273\230\350\256\244\345\256\236\344\276\213\357\274\211"
.Llit_116:
  .quad 54
  .ascii "Enumerate \345\217\252\346\216\245\345\217\227\346\227\240\345\217\202\346\225\260\343\200\201\345\205\250\347\251\272\346\236\204\351\200\240\345\255\220\347\232\204 data"
.Llit_117:
  .quad 28
  .ascii "\344\270\215\346\224\257\346\214\201\350\257\245 deriving \347\261\273\345\236\213"
.Llit_118:
  .quad 27
  .ascii "deriving \351\234\200\350\246\201\345\215\225\346\236\204\351\200\240\345\255\220"
.Llit_119:
  .quad 30
  .ascii "deriving \347\232\204\345\255\227\346\256\265\347\261\273\345\236\213\344\270\215\347\254\246"
.Llit_120:
  .quad 33
  .ascii "deriving \351\234\200\350\246\201\345\215\225\345\255\227\346\256\265\346\236\204\351\200\240\345\255\220"
.Llit_121:
  .quad 16
  .ascii "\346\234\252\347\237\245\347\232\204 record"
.Llit_122:
  .quad 22
  .ascii "record \346\234\211\346\234\252\347\237\245\345\255\227\346\256\265"
.Llit_123:
  .quad 19
  .ascii "record \347\274\272\345\260\221\345\255\227\346\256\265"
.Llit_124:
  .quad 19
  .ascii "record \345\255\227\346\256\265\351\207\215\345\244\215"
.Llit_125:
  .quad 59
  .ascii "newtype \350\246\201\346\261\202\346\223\246\351\231\244\345\220\216\346\201\260\345\245\275\344\270\200\344\270\252\351\235\236\351\200\222\345\275\222\350\277\220\350\241\214\346\227\266\345\255\227\346\256\265"
.Llit_126:
  .quad 43
  .ascii "deriving via field \345\217\252\345\205\201\350\256\270 newtype \345\243\260\346\230\216"
.Llit_127:
  .quad 51
  .ascii "deriving via field \351\234\200\350\246\201\346\230\276\345\274\217\347\232\204\345\215\225\345\255\227\346\256\265 newtype"
.Llit_128:
  .quad 30
  .ascii "where \347\273\221\345\256\232\347\274\272\345\260\221\347\261\273\345\236\213\347\255\276\345\220\215"
.Llit_129:
  .quad 44
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232case \345\210\206\346\224\257\344\271\213\351\227\264\344\270\215\344\270\200\350\207\264"
.Llit_130:
  .quad 15
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215"
.Llit_131:
  .quad 21
  .ascii "\346\234\252\346\261\202\350\247\243\347\232\204\345\205\203\345\217\230\351\207\217"
.Llit_132:
  .quad 33
  .ascii "\345\210\206\346\224\257\347\232\204\346\236\204\351\200\240\345\255\220\344\270\215\345\261\236\344\272\216\350\257\245\346\227\217"
.Llit_133:
  .quad 37
  .ascii "\350\277\220\347\256\227\347\254\246\345\217\252\345\257\271 Int \345\222\214 String \345\256\232\344\271\211"
.Llit_134:
  .quad 30
  .ascii "\350\277\220\347\256\227\347\254\246\346\234\252\345\257\271\350\257\245\347\261\273\345\236\213\345\256\232\344\271\211"
.Llit_135:
  .quad 33
  .ascii "\345\220\215\345\255\227\344\270\215\346\230\257\350\257\245\347\261\273\345\236\213\347\261\273\347\232\204\346\226\271\346\263\225"
.Llit_136:
  .quad 66
  .ascii "\346\236\204\351\200\240\345\255\220\345\255\227\346\256\265\345\234\250\350\264\237\344\275\215\347\275\256\345\274\225\347\224\250\346\234\254\346\227\217\357\274\210\344\270\215\346\273\241\350\266\263\344\270\245\346\240\274\346\255\243\346\200\247\357\274\211"
.Llit_137:
  .quad 27
  .ascii "\346\236\204\351\200\240\345\255\220\347\264\242\345\274\225\344\270\252\346\225\260\344\270\215\347\254\246"
.Llit_138:
  .quad 30
  .ascii "\346\236\204\351\200\240\345\255\220\345\272\224\347\224\250\345\275\242\346\200\201\344\270\215\345\220\210\346\263\225"
.Llit_139:
  .quad 36
  .ascii "\346\236\204\351\200\240\345\255\220\346\262\241\346\234\211\350\277\224\345\233\236\346\211\200\345\243\260\346\230\216\347\232\204\346\227\217"
.Llit_140:
  .quad 24
  .ascii "\345\272\224\347\224\250\347\273\223\346\236\234\344\270\215\346\230\257\347\261\273\345\236\213"
.Llit_141:
  .quad 35
  .ascii "handle \345\255\220\345\217\245\347\232\204\346\236\204\351\200\240\345\255\220\350\267\250 op \346\227\217"
.Llit_142:
  .quad 33
  .ascii "\345\256\236\344\276\213\346\255\247\344\271\211\357\274\232\345\255\230\345\234\250\345\244\232\344\270\252\345\200\231\351\200\211"
.Llit_143:
  .quad 33
  .ascii "\345\220\215\345\255\227\346\255\247\344\271\211\357\274\232\345\255\230\345\234\250\345\244\232\344\270\252\345\200\231\351\200\211"
.Llit_144:
  .quad 36
  .ascii "\346\236\204\351\200\240\345\255\220\346\255\247\344\271\211\357\274\232\345\255\230\345\234\250\345\244\232\344\270\252\345\200\231\351\200\211"
.Llit_145:
  .quad 38
  .ascii "handle \350\257\255\346\263\225\344\270\215\346\224\257\346\214\201\350\257\245 op \346\227\217\345\275\242\347\212\266"
.Llit_146:
  .quad 24
  .ascii "\346\211\276\344\270\215\345\210\260\346\225\210\345\272\224\347\273\223\346\236\234\346\227\217"
.Llit_147:
  .quad 38
  .ascii "main \345\270\246\345\275\242\345\217\202\357\274\210\345\205\245\345\217\243\345\277\205\351\241\273\351\233\266\345\217\202\357\274\211"
.Llit_148:
  .quad 59
  .ascii "release \346\236\204\345\273\272\351\207\214\344\275\277\347\224\250 assert\343\200\201todo \347\255\211 debug-only \346\236\204\351\200\240"
.Llit_149:
  .quad 61
  .ascii "\346\225\210\346\236\234\350\277\220\350\241\214\345\205\245\345\217\243\344\273\215\346\234\211\346\234\252\345\244\204\347\220\206\346\225\210\345\272\224\357\274\210\350\241\214\345\277\205\351\241\273\344\270\272 Nil\357\274\211"
.Llit_150:
  .quad 42
  .ascii "\351\235\236\347\272\277\346\200\247\346\227\217\347\232\204\345\255\227\346\256\265\344\270\215\350\203\275\346\230\257\347\272\277\346\200\247\347\261\273\345\236\213"
.Llit_151:
  .quad 45
  .ascii "\347\272\277\346\200\247\345\200\274\344\270\215\350\203\275\350\277\233\345\205\245\351\235\236\347\272\277\346\200\247\347\261\273\345\236\213\346\236\204\351\200\240\345\255\220"
.Llit_152:
  .quad 37
  .ascii "lambda \346\215\225\350\216\267\347\272\277\346\200\247\345\200\274\344\270\224\345\217\257\350\203\275\351\200\203\351\200\270"
.Llit_153:
  .quad 33
  .ascii "\351\241\266\345\261\202\345\256\232\344\271\211\344\270\215\350\203\275\346\230\257\347\272\277\346\200\247\347\261\273\345\236\213"
.Llit_154:
  .quad 59
  .ascii "\347\272\277\346\200\247\345\200\274\345\217\252\350\203\275\345\234\250\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\244\204\347\273\221\345\256\232\346\210\226\344\274\240\351\200\222"
.Llit_155:
  .quad 40
  .ascii "\347\272\277\346\200\247\347\261\273\345\236\213\347\232\204 binder \347\224\250\351\207\217\345\277\205\351\241\273\344\270\272 1"
.Llit_156:
  .quad 37
  .ascii "\347\261\273\345\236\213\345\261\202 binder \347\232\204\347\224\250\351\207\217\345\277\205\351\241\273\344\270\272 0"
.Llit_157:
  .quad 34
  .ascii "\351\232\220\345\274\217 binder \347\232\204\347\224\250\351\207\217\345\277\205\351\241\273\344\270\272 0"
.Llit_158:
  .quad 44
  .ascii "\347\224\250\351\207\217\344\270\272 0 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\350\242\253\344\275\277\347\224\250"
.Llit_159:
  .quad 56
  .ascii "\347\224\250\351\207\217\350\207\263\345\244\232 1 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\344\275\277\347\224\250\345\244\232\344\272\216\344\270\200\346\254\241"
.Llit_160:
  .quad 53
  .ascii "\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\217\252\345\234\250\351\203\250\345\210\206\350\267\257\345\276\204\344\270\212\350\242\253\346\266\210\350\264\271"
.Llit_161:
  .quad 53
  .ascii "\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\344\275\277\347\224\250\345\244\232\344\272\216\344\270\200\346\254\241"
.Llit_162:
  .quad 44
  .ascii "\347\224\250\351\207\217\344\270\272 1 \347\232\204 binder \345\234\250\350\277\220\350\241\214\346\227\266\346\234\252\344\275\277\347\224\250"
.Llit_163:
  .quad 51
  .ascii "\346\227\240\346\263\225\346\216\250\346\226\255\347\261\273\345\236\213\357\274\210\345\255\230\345\234\250\346\234\252\346\261\202\350\247\243\347\232\204\345\205\203\345\217\230\351\207\217\357\274\211"
.Llit_164:
  .quad 15
  .ascii "\346\234\252\345\241\253\345\206\231\347\232\204\346\264\236"
.Llit_165:
  .quad 27
  .ascii "\345\274\225\347\224\250\344\272\206\346\234\252\347\273\221\345\256\232\347\232\204\345\220\215\345\255\227"
.Llit_166:
  .quad 15
  .ascii "\346\234\252\347\237\245\347\261\273\345\236\213\347\261\273"
.Llit_167:
  .quad 27
  .ascii "\347\255\276\345\220\215\346\262\241\346\234\211\345\257\271\345\272\224\347\232\204\345\256\232\344\271\211"
.Llit_168:
  .quad 35
  .ascii "case \350\246\206\347\233\226\346\200\247\344\270\215\350\266\263\357\274\232\347\274\272\345\260\221\345\210\206\346\224\257"
.Llit_169:
  .quad 35
  .ascii "\346\217\222\345\200\274\347\274\272\345\260\221 Interp \346\210\226 Show \345\256\236\344\276\213"
.Llit_170:
  .quad 48
  .ascii "\345\256\236\344\276\213\346\220\234\347\264\242\351\200\222\345\275\222\351\242\204\347\256\227\350\200\227\345\260\275\357\274\214\344\270\215\346\230\257\347\274\272\345\256\236\344\276\213"
.Llit_171:
  .quad 15
  .ascii "\346\211\276\344\270\215\345\210\260\345\256\236\344\276\213"
.Llit_172:
  .quad 24
  .ascii "\351\234\200\350\246\201\346\201\260\345\245\275\344\270\244\344\270\252\345\256\236\345\217\202"
.Llit_173:
  .quad 60
  .ascii "instance \351\207\215\345\244\215\345\243\260\346\230\216\345\220\214\344\270\200\347\261\273\345\236\213\347\261\273\346\226\271\346\263\225\357\274\210\344\270\244\347\247\215\345\206\231\346\263\225\357\274\211"
.Llit_174:
  .quad 36
  .ascii "instance \345\220\253\346\234\252\347\237\245\347\232\204\347\261\273\345\236\213\347\261\273\346\226\271\346\263\225"
.Llit_175:
  .quad 52
  .ascii "\347\233\270\347\255\211\346\257\224\350\276\203\351\234\200\350\246\201 Eq \345\256\236\344\276\213\357\274\210\346\262\241\346\234\211\346\263\233\345\236\213\345\205\234\345\272\225\357\274\211"
.Llit_176:
  .quad 42
  .ascii "\351\234\200\350\246\201\347\261\273\345\236\213\357\274\210\350\257\245\350\241\250\350\276\276\345\274\217\344\270\215\346\230\257\347\261\273\345\236\213\357\274\211"
.Llit_177:
  .quad 18
  .ascii "\347\274\272\345\260\221\347\261\273\345\236\213\347\255\276\345\220\215"
.Llit_178:
  .quad 15
  .ascii "\351\207\215\345\244\215\347\232\204\347\255\276\345\220\215"
.Llit_179:
  .quad 15
  .ascii "\351\207\215\345\217\240\347\232\204\345\256\236\344\276\213"
.Llit_180:
  .quad 33
  .ascii "\345\256\236\344\276\213\347\274\272\345\260\221\346\211\200\351\234\200\347\232\204\347\210\266\347\261\273\345\256\236\344\276\213"
.Llit_181:
  .quad 27
  .ascii "\345\256\236\344\276\213\344\270\212\344\270\213\346\226\207\346\227\240\346\263\225\346\273\241\350\266\263"
.Llit_182:
  .quad 15
  .ascii "\351\207\215\345\244\215\347\232\204\345\256\236\344\276\213"
.Llit_183:
  .quad 53
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232case \345\210\206\346\224\257\347\273\221\345\256\232\347\232\204\345\217\230\351\207\217\346\225\260\344\270\215\345\220\214"
.Llit_184:
  .quad 36
  .ascii "\350\247\243\344\270\255\345\207\272\347\216\260\350\207\252\350\272\253\357\274\210occurs check\357\274\211"
.Llit_185:
  .quad 27
  .ascii "\351\253\230\351\230\266\345\205\203\345\217\230\351\207\217\346\227\240\346\263\225\346\261\202\350\247\243"
.Llit_186:
  .quad 36
  .ascii "\345\205\203\345\217\230\351\207\217\347\232\204\350\247\243\344\274\232\351\200\203\351\200\270\345\205\266\344\275\234\347\224\250\345\237\237"
.Llit_187:
  .quad 24
  .ascii "\344\270\215\350\203\275\351\207\215\345\256\232\344\271\211\345\206\205\345\273\272\345\220\215"
.Llit_188:
  .quad 87
  .ascii "\347\273\210\346\255\242\346\200\247\345\210\206\346\236\220\351\242\204\347\256\227\350\200\227\345\260\275\357\274\210\345\244\247\345\260\217\345\217\230\345\214\226\345\233\276\351\227\255\345\214\205\346\234\252\346\224\266\346\225\233\357\274\211\357\274\214\344\270\215\346\230\257\350\257\201\346\230\216\344\270\215\347\273\210\346\255\242"
.Llit_189:
  .quad 21
  .ascii "\346\227\240\346\263\225\350\257\201\346\230\216\347\273\210\346\255\242\346\200\247"
.Llit_190:
  .quad 36
  .ascii "\345\210\206\346\224\257\347\232\204\345\256\236\345\217\202\345\244\232\344\272\216\346\236\204\351\200\240\345\255\220\345\255\227\346\256\265"
.Llit_191:
  .quad 24
  .ascii "axiom \344\270\215\350\203\275\345\270\246\345\256\232\344\271\211\344\275\223"
.Llit_192:
  .quad 24
  .ascii "\345\256\207\345\256\231\345\261\202\347\272\247\345\277\205\351\241\273\351\235\236\350\264\237"
.Llit_193:
  .quad 45
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232\346\236\204\351\200\240\345\255\220\345\256\236\345\217\202\344\270\252\346\225\260\344\270\215\345\220\214"
.Llit_194:
  .quad 41
  .ascii "\347\261\273\345\236\213\344\270\215\345\214\271\351\205\215\357\274\232case \345\210\206\346\224\257\346\225\260\351\207\217\344\270\215\345\220\214"
.Llit_195:
  .quad 50
  .ascii "Type \351\234\200\350\246\201\346\201\260\345\245\275\344\270\200\344\270\252\351\235\236\350\264\237\345\261\202\347\272\247\346\210\226\344\270\215\345\270\246\345\261\202\347\272\247"
.Llit_196:
  .quad 30
  .ascii "\345\256\236\345\217\202\350\277\207\345\244\232\357\274\210\344\270\215\346\230\257\345\207\275\346\225\260\357\274\211"
.Llit_197:
  .quad 73
  .ascii "record \345\255\227\351\235\242\351\207\217\346\234\252\351\231\215\347\272\247\344\270\272\346\236\204\351\200\240\345\255\220\345\260\261\350\277\233\345\205\245\347\262\276\345\214\226\357\274\210\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\357\274\211"
.Llit_198:
  .quad 30
  .ascii "\346\250\241\345\274\217\347\237\251\351\230\265\351\200\222\345\275\222\350\200\227\345\260\275\347\207\203\346\226\231"
.Llit_199:
  .quad 29
  .ascii "case \345\217\252\346\224\257\346\214\201\346\236\204\351\200\240\345\255\220\346\250\241\345\274\217"
.Llit_200:
  .quad 32
  .ascii "case \347\232\204\346\243\200\346\237\245\351\241\271\344\270\215\346\230\257\345\275\222\347\272\263\346\227\217"
.Llit_201:
  .quad 25
  .ascii "Nat \345\255\227\351\235\242\351\207\217\350\266\205\345\207\272\350\214\203\345\233\264"
.Llit_202:
  .quad 36
  .ascii "\345\265\214\345\245\227\346\250\241\345\274\217\345\277\205\351\241\273\346\230\257\346\236\204\351\200\240\345\255\220\346\250\241\345\274\217"
.Llit_203:
  .quad 43
  .ascii "lambda \347\232\204\345\275\242\345\217\202\345\244\232\344\272\216\346\234\237\346\234\233\347\232\204\345\207\275\346\225\260\347\261\273\345\236\213"
.Llit_204:
  .quad 25
  .ascii "lambda \347\274\272\345\260\221\347\261\273\345\236\213\347\255\276\345\220\215"
.Llit_205:
  .quad 21
  .ascii "\347\256\255\345\244\264\347\261\273\345\236\213\344\270\215\345\220\210\346\263\225"
.Llit_206:
  .quad 61
  .ascii "Int\343\200\201String\343\200\201Nat \347\232\204 case \345\217\252\346\216\245\345\217\227\345\255\227\351\235\242\351\207\217\346\210\226\345\217\230\351\207\217\346\250\241\345\274\217"
.Llit_207:
  .quad 64
  .ascii "Int\343\200\201String\343\200\201Nat \347\232\204 case \351\234\200\350\246\201\345\217\230\351\207\217\346\210\226\351\200\232\351\205\215\347\254\246\345\205\234\345\272\225\345\210\206\346\224\257"
.Llit_208:
  .quad 40
  .ascii "@ \350\246\206\347\233\226\351\234\200\350\246\201\351\232\220\345\274\217 String \345\256\236\344\276\213\345\217\202\346\225\260"
.Llit_209:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\261\273\350\207\263\345\260\221\351\234\200\350\246\201\344\270\200\344\270\252\345\217\202\346\225\260"
.Llit_210:
  .quad 55
  .ascii "\345\256\236\344\276\213\345\272\224\345\243\260\346\230\216\345\234\250 class \346\210\226 head \347\261\273\345\236\213\347\232\204\345\256\232\344\271\211\346\250\241\345\235\227"
.Llit_211:
  .quad 36
  .ascii "instance \347\274\272\345\260\221\347\261\273\345\236\213\347\261\273\346\226\271\346\263\225\345\256\236\347\216\260"
.Llit_212:
  .quad 30
  .ascii "\347\272\246\346\235\237\345\277\205\351\241\273\346\230\257\347\261\273\345\236\213\347\261\273\345\272\224\347\224\250"
.Llit_213:
  .quad 36
  .ascii "instance \345\244\264\345\277\205\351\241\273\346\230\257\347\261\273\345\236\213\347\261\273\345\272\224\347\224\250"
.Llit_214:
  .quad 33
  .ascii "\347\264\242\345\274\225\345\275\222\344\270\200\345\214\226\350\200\227\345\260\275\345\275\222\347\272\246\347\207\203\346\226\231"
.Llit_215:
  .quad 45
  .ascii "\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276\357\274\210\347\264\242\345\274\225\347\272\246\346\235\237\344\270\215\345\217\257\346\273\241\350\266\263\357\274\211"
.Llit_216:
  .quad 45
  .ascii "\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276\357\274\210\344\270\212\344\270\213\346\226\207\345\220\253\347\251\272\345\275\222\347\272\263\346\227\217\357\274\211"
.Llit_217:
  .quad 39
  .ascii "\351\232\220\345\274\217\345\275\242\345\217\202\345\277\205\351\241\273\346\230\257\347\261\273\345\236\213\346\210\226\345\275\222\347\272\263\346\227\217"
.Llit_218:
  .quad 21
  .ascii "\346\264\236\347\274\272\345\260\221\346\234\237\346\234\233\347\261\273\345\236\213"
.Llit_219:
  .quad 18
  .ascii "\345\207\275\346\225\260\346\262\241\346\234\211\345\255\220\345\217\245"
.Llit_220:
  .quad 66
  .ascii "do \345\235\227\346\234\252\351\231\215\347\272\247\344\270\272 bind \345\272\224\347\224\250\345\260\261\350\277\233\345\205\245\347\262\276\345\214\226\357\274\210\345\206\205\351\203\250\344\270\215\345\217\230\351\207\217\357\274\211"
.Llit_221:
  .quad 30
  .ascii "\345\256\232\344\271\211\347\232\204\345\275\242\345\217\202\345\277\205\351\241\273\346\230\257\345\217\230\351\207\217"
.Llit_222:
  .quad 27
  .ascii "\345\256\232\344\271\211\347\232\204\345\275\242\345\217\202\345\244\232\344\272\216\347\255\276\345\220\215"
.Llit_223:
  .quad 56
  .ascii "data \345\243\260\346\230\216\347\232\204 kind \345\277\205\351\241\273\346\230\257\344\273\245 Type \347\273\223\345\260\276\347\232\204\347\256\255\345\244\264\351\223\276"
.Llit_224:
  .quad 51
  .ascii "\345\255\220\345\217\245\350\242\253\345\211\215\351\235\242\347\232\204\345\255\220\345\217\245\345\256\214\345\205\250\350\246\206\347\233\226\357\274\210\344\270\215\345\217\257\350\276\276\357\274\211"
.Llit_225:
  .quad 33
  .ascii "\345\255\220\345\217\245\347\232\204\346\250\241\345\274\217\345\244\232\344\272\216\345\207\275\346\225\260\345\205\203\346\225\260"
.Llit_226:
  .quad 27
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\345\277\205\351\241\273\345\234\250\346\234\200\345\220\216"
.Llit_227:
  .quad 54
  .ascii "\347\272\277\346\200\247\346\215\225\350\216\267\346\243\200\346\237\245\350\200\227\345\260\275\345\275\222\347\272\246\347\207\203\346\226\231\357\274\210\344\277\235\345\256\210\346\213\222\347\273\235\357\274\211"
.Llit_228:
  .quad 41
  .ascii "case \345\210\206\346\224\257\347\232\204\345\256\236\345\217\202\345\260\221\344\272\216\346\236\204\351\200\240\345\255\220\345\255\227\346\256\265"
.Llit_229:
  .quad 52
  .ascii "Bool \347\232\204 case \345\217\252\346\216\245\345\217\227 True\343\200\201False \346\210\226\345\217\230\351\207\217\346\250\241\345\274\217"
.Llit_230:
  .quad 16
  .ascii "unify: expected "
.Llit_231:
  .quad 13
  .ascii "unify: found "
.Llit_232:
  .quad 25
  .ascii "not covered by any branch"
.Llit_233:
  .quad 2
  .ascii ", "
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeText:
  mov rax, 1284
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Elab_x36_46_x36_TcCode]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_show
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeOf:
  mov rax, 1285
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1712
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 114
  jne .L2
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 114
  mov rax, rdx
  jmp .L3
  .L2:
  cmp rbx, 113
  jne .L4
  .L2x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 113
  mov rax, rdx
  jmp .L5
  .L4:
  cmp rbx, 112
  jne .L6
  .L4x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 112
  mov rax, rdx
  jmp .L7
  .L6:
  cmp rbx, 111
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 111
  mov rax, rdx
  jmp .L9
  .L8:
  cmp rbx, 110
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 110
  mov rax, rdx
  jmp .L11
  .L10:
  cmp rbx, 109
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 109
  mov rax, rdx
  jmp .L13
  .L12:
  cmp rbx, 108
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 108
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 107
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 107
  mov rax, rdx
  jmp .L17
  .L16:
  cmp rbx, 106
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 106
  mov rax, rdx
  jmp .L19
  .L18:
  cmp rbx, 105
  jne .L20
  .L18x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 105
  mov rax, rdx
  jmp .L21
  .L20:
  cmp rbx, 104
  jne .L22
  .L20x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 104
  mov rax, rdx
  jmp .L23
  .L22:
  cmp rbx, 103
  jne .L24
  .L22x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 103
  mov rax, rdx
  jmp .L25
  .L24:
  cmp rbx, 102
  jne .L26
  .L24x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 102
  mov rax, rdx
  jmp .L27
  .L26:
  cmp rbx, 101
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 101
  mov rax, rdx
  jmp .L29
  .L28:
  cmp rbx, 100
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 100
  mov rax, rdx
  jmp .L31
  .L30:
  cmp rbx, 99
  jne .L32
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 99
  mov rax, rdx
  jmp .L33
  .L32:
  cmp rbx, 98
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 98
  mov rax, rdx
  jmp .L35
  .L34:
  cmp rbx, 97
  jne .L36
  .L34x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 97
  mov rax, rdx
  jmp .L37
  .L36:
  cmp rbx, 96
  jne .L38
  .L36x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 96
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 95
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 95
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 94
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 94
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 93
  jne .L44
  .L42x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 93
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 92
  jne .L46
  .L44x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 92
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 91
  jne .L48
  .L46x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 91
  mov rax, rdx
  jmp .L49
  .L48:
  cmp rbx, 90
  jne .L50
  .L48x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 90
  mov rax, rdx
  jmp .L51
  .L50:
  cmp rbx, 89
  jne .L52
  .L50x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 89
  mov rax, rdx
  jmp .L53
  .L52:
  cmp rbx, 88
  jne .L54
  .L52x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 88
  mov rax, rdx
  jmp .L55
  .L54:
  cmp rbx, 87
  jne .L56
  .L54x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 87
  mov rax, rdx
  jmp .L57
  .L56:
  cmp rbx, 86
  jne .L58
  .L56x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 86
  mov rax, rdx
  jmp .L59
  .L58:
  cmp rbx, 85
  jne .L60
  .L58x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 85
  mov rax, rdx
  jmp .L61
  .L60:
  cmp rbx, 84
  jne .L62
  .L60x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 84
  mov rax, rdx
  jmp .L63
  .L62:
  cmp rbx, 83
  jne .L64
  .L62x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov rax, rdx
  jmp .L65
  .L64:
  cmp rbx, 82
  jne .L66
  .L64x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 82
  mov rax, rdx
  jmp .L67
  .L66:
  cmp rbx, 81
  jne .L68
  .L66x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 81
  mov rax, rdx
  jmp .L69
  .L68:
  cmp rbx, 80
  jne .L70
  .L68x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 80
  mov rax, rdx
  jmp .L71
  .L70:
  cmp rbx, 79
  jne .L72
  .L70x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 79
  mov rax, rdx
  jmp .L73
  .L72:
  cmp rbx, 78
  jne .L74
  .L72x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 78
  mov rax, rdx
  jmp .L75
  .L74:
  cmp rbx, 77
  jne .L76
  .L74x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 77
  mov rax, rdx
  jmp .L77
  .L76:
  cmp rbx, 76
  jne .L78
  .L76x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 76
  mov rax, rdx
  jmp .L79
  .L78:
  cmp rbx, 75
  jne .L80
  .L78x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 75
  mov rax, rdx
  jmp .L81
  .L80:
  cmp rbx, 74
  jne .L82
  .L80x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 74
  mov rax, rdx
  jmp .L83
  .L82:
  cmp rbx, 73
  jne .L84
  .L82x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 73
  mov rax, rdx
  jmp .L85
  .L84:
  cmp rbx, 72
  jne .L86
  .L84x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 72
  mov rax, rdx
  jmp .L87
  .L86:
  cmp rbx, 71
  jne .L88
  .L86x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 71
  mov rax, rdx
  jmp .L89
  .L88:
  cmp rbx, 70
  jne .L90
  .L88x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 70
  mov rax, rdx
  jmp .L91
  .L90:
  cmp rbx, 69
  jne .L92
  .L90x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 69
  mov rax, rdx
  jmp .L93
  .L92:
  cmp rbx, 68
  jne .L94
  .L92x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 68
  mov rax, rdx
  jmp .L95
  .L94:
  cmp rbx, 67
  jne .L96
  .L94x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 67
  mov rax, rdx
  jmp .L97
  .L96:
  cmp rbx, 66
  jne .L98
  .L96x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 66
  mov rax, rdx
  jmp .L99
  .L98:
  cmp rbx, 65
  jne .L100
  .L98x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 65
  mov rax, rdx
  jmp .L101
  .L100:
  cmp rbx, 64
  jne .L102
  .L100x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 64
  mov rax, rdx
  jmp .L103
  .L102:
  cmp rbx, 63
  jne .L104
  .L102x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 63
  mov rax, rdx
  jmp .L105
  .L104:
  cmp rbx, 62
  jne .L106
  .L104x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov rax, rdx
  jmp .L107
  .L106:
  cmp rbx, 61
  jne .L108
  .L106x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, rdx
  jmp .L109
  .L108:
  cmp rbx, 60
  jne .L110
  .L108x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 60
  mov rax, rdx
  jmp .L111
  .L110:
  cmp rbx, 59
  jne .L112
  .L110x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, rdx
  jmp .L113
  .L112:
  cmp rbx, 58
  jne .L114
  .L112x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 58
  mov rax, rdx
  jmp .L115
  .L114:
  cmp rbx, 57
  jne .L116
  .L114x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 57
  mov rax, rdx
  jmp .L117
  .L116:
  cmp rbx, 56
  jne .L118
  .L116x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov rax, rdx
  jmp .L119
  .L118:
  cmp rbx, 55
  jne .L120
  .L118x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov rax, rdx
  jmp .L121
  .L120:
  cmp rbx, 54
  jne .L122
  .L120x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, rdx
  jmp .L123
  .L122:
  cmp rbx, 53
  jne .L124
  .L122x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov rax, rdx
  jmp .L125
  .L124:
  cmp rbx, 52
  jne .L126
  .L124x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, rdx
  jmp .L127
  .L126:
  cmp rbx, 51
  jne .L128
  .L126x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 51
  mov rax, rdx
  jmp .L129
  .L128:
  cmp rbx, 50
  jne .L130
  .L128x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 50
  mov rax, rdx
  jmp .L131
  .L130:
  cmp rbx, 49
  jne .L132
  .L130x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 49
  mov rax, rdx
  jmp .L133
  .L132:
  cmp rbx, 48
  jne .L134
  .L132x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 48
  mov rax, rdx
  jmp .L135
  .L134:
  cmp rbx, 47
  jne .L136
  .L134x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 47
  mov rax, rdx
  jmp .L137
  .L136:
  cmp rbx, 46
  jne .L138
  .L136x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov rax, rdx
  jmp .L139
  .L138:
  cmp rbx, 45
  jne .L140
  .L138x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, rdx
  jmp .L141
  .L140:
  cmp rbx, 44
  jne .L142
  .L140x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, rdx
  jmp .L143
  .L142:
  cmp rbx, 43
  jne .L144
  .L142x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, rdx
  jmp .L145
  .L144:
  cmp rbx, 42
  jne .L146
  .L144x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, rdx
  jmp .L147
  .L146:
  cmp rbx, 41
  jne .L148
  .L146x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  jmp .L149
  .L148:
  cmp rbx, 40
  jne .L150
  .L148x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, rdx
  jmp .L151
  .L150:
  cmp rbx, 39
  jne .L152
  .L150x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  jmp .L153
  .L152:
  cmp rbx, 38
  jne .L154
  .L152x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, rdx
  jmp .L155
  .L154:
  cmp rbx, 37
  jne .L156
  .L154x:
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, rdx
  jmp .L157
  .L156:
  cmp rbx, 36
  jne .L158
  .L156x:
  call rt_alloc16
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  jmp .L159
  .L158:
  cmp rbx, 35
  jne .L160
  .L158x:
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  jmp .L161
  .L160:
  cmp rbx, 34
  jne .L162
  .L160x:
  call rt_alloc16
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, rdx
  jmp .L163
  .L162:
  cmp rbx, 33
  jne .L164
  .L162x:
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, rdx
  jmp .L165
  .L164:
  cmp rbx, 32
  jne .L166
  .L164x:
  call rt_alloc16
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, rdx
  jmp .L167
  .L166:
  cmp rbx, 31
  jne .L168
  .L166x:
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  jmp .L169
  .L168:
  cmp rbx, 30
  jne .L170
  .L168x:
  call rt_alloc16
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, rdx
  jmp .L171
  .L170:
  cmp rbx, 29
  jne .L172
  .L170x:
  call rt_alloc16
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  jmp .L173
  .L172:
  cmp rbx, 28
  jne .L174
  .L172x:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, rdx
  jmp .L175
  .L174:
  cmp rbx, 27
  jne .L176
  .L174x:
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, rdx
  jmp .L177
  .L176:
  cmp rbx, 26
  jne .L178
  .L176x:
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, rdx
  jmp .L179
  .L178:
  cmp rbx, 25
  jne .L180
  .L178x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, rdx
  jmp .L181
  .L180:
  cmp rbx, 24
  jne .L182
  .L180x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, rdx
  jmp .L183
  .L182:
  cmp rbx, 23
  jne .L184
  .L182x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, rdx
  jmp .L185
  .L184:
  cmp rbx, 22
  jne .L186
  .L184x:
  call rt_alloc16
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  jmp .L187
  .L186:
  cmp rbx, 21
  jne .L188
  .L186x:
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, rdx
  jmp .L189
  .L188:
  cmp rbx, 20
  jne .L190
  .L188x:
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, rdx
  jmp .L191
  .L190:
  cmp rbx, 19
  jne .L192
  .L190x:
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, rdx
  jmp .L193
  .L192:
  cmp rbx, 18
  jne .L194
  .L192x:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, rdx
  jmp .L195
  .L194:
  cmp rbx, 17
  jne .L196
  .L194x:
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, rdx
  jmp .L197
  .L196:
  cmp rbx, 16
  jne .L198
  .L196x:
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, rdx
  jmp .L199
  .L198:
  cmp rbx, 15
  jne .L200
  .L198x:
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  jmp .L201
  .L200:
  cmp rbx, 14
  jne .L202
  .L200x:
  call rt_alloc16
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  jmp .L203
  .L202:
  cmp rbx, 13
  jne .L204
  .L202x:
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  jmp .L205
  .L204:
  cmp rbx, 12
  jne .L206
  .L204x:
  call rt_alloc16
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L207
  .L206:
  cmp rbx, 11
  jne .L208
  .L206x:
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L209
  .L208:
  cmp rbx, 10
  jne .L210
  .L208x:
  call rt_alloc16
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L211
  .L210:
  cmp rbx, 9
  jne .L212
  .L210x:
  call rt_alloc16
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L213
  .L212:
  cmp rbx, 8
  jne .L214
  .L212x:
  call rt_alloc16
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L215
  .L214:
  cmp rbx, 7
  jne .L216
  .L214x:
  call rt_alloc16
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L217
  .L216:
  cmp rbx, 6
  jne .L218
  .L216x:
  call rt_alloc16
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L219
  .L218:
  cmp rbx, 5
  jne .L220
  .L218x:
  call rt_alloc16
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L221
  .L220:
  cmp rbx, 4
  jne .L222
  .L220x:
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L223
  .L222:
  cmp rbx, 3
  jne .L224
  .L222x:
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L225
  .L224:
  cmp rbx, 2
  jne .L226
  .L224x:
  call rt_alloc16
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L227
  .L226:
  cmp rbx, 1
  jne .L228
  .L226x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L229
  .L228:
  test rbx, rbx
  jne .L230
  .L228x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L231
  .L230:
  call rt_trap_impossible
  .L231:
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L203:
  .L201:
  .L199:
  .L197:
  .L195:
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
  .L97:
  .L95:
  .L93:
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  .L79:
  .L77:
  .L75:
  .L73:
  .L71:
  .L69:
  .L67:
  .L65:
  .L63:
  .L61:
  .L59:
  .L57:
  .L55:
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
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCode
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCode:
  mov rax, 1286
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L232:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeText
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTemplate:
  mov rax, 1287
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L233:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 114
  jne .L234
  lea rax, [rip + .Llit_0]
  jmp .L235
  .L234:
  cmp rbx, 82
  jne .L236
  .L234x:
  lea rax, [rip + .Llit_1]
  jmp .L237
  .L236:
  cmp rbx, 81
  jne .L238
  .L236x:
  lea rax, [rip + .Llit_2]
  jmp .L239
  .L238:
  cmp rbx, 80
  jne .L240
  .L238x:
  lea rax, [rip + .Llit_3]
  jmp .L241
  .L240:
  cmp rbx, 79
  jne .L242
  .L240x:
  lea rax, [rip + .Llit_4]
  jmp .L243
  .L242:
  cmp rbx, 78
  jne .L244
  .L242x:
  lea rax, [rip + .Llit_5]
  jmp .L245
  .L244:
  cmp rbx, 77
  jne .L246
  .L244x:
  lea rax, [rip + .Llit_6]
  jmp .L247
  .L246:
  cmp rbx, 76
  jne .L248
  .L246x:
  lea rax, [rip + .Llit_7]
  jmp .L249
  .L248:
  cmp rbx, 75
  jne .L250
  .L248x:
  lea rax, [rip + .Llit_8]
  jmp .L251
  .L250:
  cmp rbx, 74
  jne .L252
  .L250x:
  lea rax, [rip + .Llit_9]
  jmp .L253
  .L252:
  cmp rbx, 73
  jne .L254
  .L252x:
  lea rax, [rip + .Llit_10]
  jmp .L255
  .L254:
  cmp rbx, 72
  jne .L256
  .L254x:
  lea rax, [rip + .Llit_11]
  jmp .L257
  .L256:
  cmp rbx, 71
  jne .L258
  .L256x:
  lea rax, [rip + .Llit_12]
  jmp .L259
  .L258:
  cmp rbx, 70
  jne .L260
  .L258x:
  lea rax, [rip + .Llit_13]
  jmp .L261
  .L260:
  cmp rbx, 69
  jne .L262
  .L260x:
  lea rax, [rip + .Llit_14]
  jmp .L263
  .L262:
  cmp rbx, 68
  jne .L264
  .L262x:
  lea rax, [rip + .Llit_15]
  jmp .L265
  .L264:
  cmp rbx, 67
  jne .L266
  .L264x:
  lea rax, [rip + .Llit_16]
  jmp .L267
  .L266:
  cmp rbx, 113
  jne .L268
  .L266x:
  lea rax, [rip + .Llit_17]
  jmp .L269
  .L268:
  cmp rbx, 112
  jne .L270
  .L268x:
  lea rax, [rip + .Llit_18]
  jmp .L271
  .L270:
  cmp rbx, 111
  jne .L272
  .L270x:
  lea rax, [rip + .Llit_19]
  jmp .L273
  .L272:
  cmp rbx, 110
  jne .L274
  .L272x:
  lea rax, [rip + .Llit_20]
  jmp .L275
  .L274:
  cmp rbx, 109
  jne .L276
  .L274x:
  lea rax, [rip + .Llit_21]
  jmp .L277
  .L276:
  cmp rbx, 108
  jne .L278
  .L276x:
  lea rax, [rip + .Llit_22]
  jmp .L279
  .L278:
  cmp rbx, 107
  jne .L280
  .L278x:
  lea rax, [rip + .Llit_23]
  jmp .L281
  .L280:
  cmp rbx, 106
  jne .L282
  .L280x:
  lea rax, [rip + .Llit_24]
  jmp .L283
  .L282:
  cmp rbx, 105
  jne .L284
  .L282x:
  lea rax, [rip + .Llit_25]
  jmp .L285
  .L284:
  cmp rbx, 104
  jne .L286
  .L284x:
  lea rax, [rip + .Llit_26]
  jmp .L287
  .L286:
  cmp rbx, 103
  jne .L288
  .L286x:
  lea rax, [rip + .Llit_27]
  jmp .L289
  .L288:
  cmp rbx, 102
  jne .L290
  .L288x:
  lea rax, [rip + .Llit_28]
  jmp .L291
  .L290:
  cmp rbx, 101
  jne .L292
  .L290x:
  lea rax, [rip + .Llit_29]
  jmp .L293
  .L292:
  cmp rbx, 100
  jne .L294
  .L292x:
  lea rax, [rip + .Llit_30]
  jmp .L295
  .L294:
  cmp rbx, 99
  jne .L296
  .L294x:
  lea rax, [rip + .Llit_31]
  jmp .L297
  .L296:
  cmp rbx, 98
  jne .L298
  .L296x:
  lea rax, [rip + .Llit_32]
  jmp .L299
  .L298:
  cmp rbx, 97
  jne .L300
  .L298x:
  lea rax, [rip + .Llit_33]
  jmp .L301
  .L300:
  cmp rbx, 96
  jne .L302
  .L300x:
  lea rax, [rip + .Llit_34]
  jmp .L303
  .L302:
  cmp rbx, 95
  jne .L304
  .L302x:
  lea rax, [rip + .Llit_35]
  jmp .L305
  .L304:
  cmp rbx, 94
  jne .L306
  .L304x:
  lea rax, [rip + .Llit_36]
  jmp .L307
  .L306:
  cmp rbx, 93
  jne .L308
  .L306x:
  lea rax, [rip + .Llit_37]
  jmp .L309
  .L308:
  cmp rbx, 92
  jne .L310
  .L308x:
  lea rax, [rip + .Llit_38]
  jmp .L311
  .L310:
  cmp rbx, 91
  jne .L312
  .L310x:
  lea rax, [rip + .Llit_39]
  jmp .L313
  .L312:
  cmp rbx, 90
  jne .L314
  .L312x:
  lea rax, [rip + .Llit_40]
  jmp .L315
  .L314:
  cmp rbx, 89
  jne .L316
  .L314x:
  lea rax, [rip + .Llit_41]
  jmp .L317
  .L316:
  cmp rbx, 88
  jne .L318
  .L316x:
  lea rax, [rip + .Llit_42]
  jmp .L319
  .L318:
  cmp rbx, 87
  jne .L320
  .L318x:
  lea rax, [rip + .Llit_43]
  jmp .L321
  .L320:
  cmp rbx, 86
  jne .L322
  .L320x:
  lea rax, [rip + .Llit_44]
  jmp .L323
  .L322:
  cmp rbx, 85
  jne .L324
  .L322x:
  lea rax, [rip + .Llit_45]
  jmp .L325
  .L324:
  cmp rbx, 84
  jne .L326
  .L324x:
  lea rax, [rip + .Llit_46]
  jmp .L327
  .L326:
  cmp rbx, 83
  jne .L328
  .L326x:
  lea rax, [rip + .Llit_47]
  jmp .L329
  .L328:
  cmp rbx, 66
  jne .L330
  .L328x:
  lea rax, [rip + .Llit_48]
  jmp .L331
  .L330:
  cmp rbx, 65
  jne .L332
  .L330x:
  lea rax, [rip + .Llit_49]
  jmp .L333
  .L332:
  cmp rbx, 64
  jne .L334
  .L332x:
  lea rax, [rip + .Llit_50]
  jmp .L335
  .L334:
  cmp rbx, 63
  jne .L336
  .L334x:
  lea rax, [rip + .Llit_51]
  jmp .L337
  .L336:
  cmp rbx, 62
  jne .L338
  .L336x:
  lea rax, [rip + .Llit_52]
  jmp .L339
  .L338:
  cmp rbx, 61
  jne .L340
  .L338x:
  lea rax, [rip + .Llit_53]
  jmp .L341
  .L340:
  cmp rbx, 60
  jne .L342
  .L340x:
  lea rax, [rip + .Llit_54]
  jmp .L343
  .L342:
  cmp rbx, 59
  jne .L344
  .L342x:
  lea rax, [rip + .Llit_55]
  jmp .L345
  .L344:
  cmp rbx, 58
  jne .L346
  .L344x:
  lea rax, [rip + .Llit_56]
  jmp .L347
  .L346:
  cmp rbx, 57
  jne .L348
  .L346x:
  lea rax, [rip + .Llit_57]
  jmp .L349
  .L348:
  cmp rbx, 56
  jne .L350
  .L348x:
  lea rax, [rip + .Llit_58]
  jmp .L351
  .L350:
  cmp rbx, 55
  jne .L352
  .L350x:
  lea rax, [rip + .Llit_59]
  jmp .L353
  .L352:
  cmp rbx, 54
  jne .L354
  .L352x:
  lea rax, [rip + .Llit_60]
  jmp .L355
  .L354:
  cmp rbx, 53
  jne .L356
  .L354x:
  lea rax, [rip + .Llit_61]
  jmp .L357
  .L356:
  cmp rbx, 52
  jne .L358
  .L356x:
  lea rax, [rip + .Llit_62]
  jmp .L359
  .L358:
  cmp rbx, 51
  jne .L360
  .L358x:
  lea rax, [rip + .Llit_63]
  jmp .L361
  .L360:
  cmp rbx, 50
  jne .L362
  .L360x:
  lea rax, [rip + .Llit_64]
  jmp .L363
  .L362:
  cmp rbx, 49
  jne .L364
  .L362x:
  lea rax, [rip + .Llit_65]
  jmp .L365
  .L364:
  cmp rbx, 48
  jne .L366
  .L364x:
  lea rax, [rip + .Llit_66]
  jmp .L367
  .L366:
  cmp rbx, 47
  jne .L368
  .L366x:
  lea rax, [rip + .Llit_67]
  jmp .L369
  .L368:
  cmp rbx, 46
  jne .L370
  .L368x:
  lea rax, [rip + .Llit_68]
  jmp .L371
  .L370:
  cmp rbx, 45
  jne .L372
  .L370x:
  lea rax, [rip + .Llit_69]
  jmp .L373
  .L372:
  cmp rbx, 44
  jne .L374
  .L372x:
  lea rax, [rip + .Llit_70]
  jmp .L375
  .L374:
  cmp rbx, 43
  jne .L376
  .L374x:
  lea rax, [rip + .Llit_71]
  jmp .L377
  .L376:
  cmp rbx, 42
  jne .L378
  .L376x:
  lea rax, [rip + .Llit_72]
  jmp .L379
  .L378:
  cmp rbx, 41
  jne .L380
  .L378x:
  lea rax, [rip + .Llit_73]
  jmp .L381
  .L380:
  cmp rbx, 40
  jne .L382
  .L380x:
  lea rax, [rip + .Llit_74]
  jmp .L383
  .L382:
  cmp rbx, 5
  jne .L384
  .L382x:
  lea rax, [rip + .Llit_75]
  jmp .L385
  .L384:
  cmp rbx, 39
  jne .L386
  .L384x:
  lea rax, [rip + .Llit_76]
  jmp .L387
  .L386:
  cmp rbx, 38
  jne .L388
  .L386x:
  lea rax, [rip + .Llit_77]
  jmp .L389
  .L388:
  cmp rbx, 37
  jne .L390
  .L388x:
  lea rax, [rip + .Llit_78]
  jmp .L391
  .L390:
  cmp rbx, 36
  jne .L392
  .L390x:
  lea rax, [rip + .Llit_79]
  jmp .L393
  .L392:
  cmp rbx, 35
  jne .L394
  .L392x:
  lea rax, [rip + .Llit_80]
  jmp .L395
  .L394:
  cmp rbx, 34
  jne .L396
  .L394x:
  lea rax, [rip + .Llit_81]
  jmp .L397
  .L396:
  cmp rbx, 33
  jne .L398
  .L396x:
  lea rax, [rip + .Llit_82]
  jmp .L399
  .L398:
  cmp rbx, 32
  jne .L400
  .L398x:
  lea rax, [rip + .Llit_83]
  jmp .L401
  .L400:
  cmp rbx, 31
  jne .L402
  .L400x:
  lea rax, [rip + .Llit_84]
  jmp .L403
  .L402:
  cmp rbx, 30
  jne .L404
  .L402x:
  lea rax, [rip + .Llit_85]
  jmp .L405
  .L404:
  cmp rbx, 29
  jne .L406
  .L404x:
  lea rax, [rip + .Llit_86]
  jmp .L407
  .L406:
  cmp rbx, 28
  jne .L408
  .L406x:
  lea rax, [rip + .Llit_87]
  jmp .L409
  .L408:
  cmp rbx, 27
  jne .L410
  .L408x:
  lea rax, [rip + .Llit_88]
  jmp .L411
  .L410:
  cmp rbx, 26
  jne .L412
  .L410x:
  lea rax, [rip + .Llit_89]
  jmp .L413
  .L412:
  cmp rbx, 25
  jne .L414
  .L412x:
  lea rax, [rip + .Llit_90]
  jmp .L415
  .L414:
  cmp rbx, 24
  jne .L416
  .L414x:
  lea rax, [rip + .Llit_91]
  jmp .L417
  .L416:
  cmp rbx, 23
  jne .L418
  .L416x:
  lea rax, [rip + .Llit_92]
  jmp .L419
  .L418:
  cmp rbx, 22
  jne .L420
  .L418x:
  lea rax, [rip + .Llit_93]
  jmp .L421
  .L420:
  cmp rbx, 21
  jne .L422
  .L420x:
  lea rax, [rip + .Llit_94]
  jmp .L423
  .L422:
  cmp rbx, 20
  jne .L424
  .L422x:
  lea rax, [rip + .Llit_95]
  jmp .L425
  .L424:
  cmp rbx, 19
  jne .L426
  .L424x:
  lea rax, [rip + .Llit_96]
  jmp .L427
  .L426:
  cmp rbx, 18
  jne .L428
  .L426x:
  lea rax, [rip + .Llit_97]
  jmp .L429
  .L428:
  cmp rbx, 17
  jne .L430
  .L428x:
  lea rax, [rip + .Llit_98]
  jmp .L431
  .L430:
  cmp rbx, 16
  jne .L432
  .L430x:
  lea rax, [rip + .Llit_99]
  jmp .L433
  .L432:
  cmp rbx, 15
  jne .L434
  .L432x:
  lea rax, [rip + .Llit_100]
  jmp .L435
  .L434:
  cmp rbx, 14
  jne .L436
  .L434x:
  lea rax, [rip + .Llit_101]
  jmp .L437
  .L436:
  cmp rbx, 13
  jne .L438
  .L436x:
  lea rax, [rip + .Llit_102]
  jmp .L439
  .L438:
  cmp rbx, 12
  jne .L440
  .L438x:
  lea rax, [rip + .Llit_103]
  jmp .L441
  .L440:
  cmp rbx, 11
  jne .L442
  .L440x:
  lea rax, [rip + .Llit_104]
  jmp .L443
  .L442:
  cmp rbx, 10
  jne .L444
  .L442x:
  lea rax, [rip + .Llit_105]
  jmp .L445
  .L444:
  cmp rbx, 9
  jne .L446
  .L444x:
  lea rax, [rip + .Llit_106]
  jmp .L447
  .L446:
  cmp rbx, 8
  jne .L448
  .L446x:
  lea rax, [rip + .Llit_107]
  jmp .L449
  .L448:
  cmp rbx, 7
  jne .L450
  .L448x:
  lea rax, [rip + .Llit_108]
  jmp .L451
  .L450:
  cmp rbx, 6
  jne .L452
  .L450x:
  lea rax, [rip + .Llit_109]
  jmp .L453
  .L452:
  cmp rbx, 4
  jne .L454
  .L452x:
  lea rax, [rip + .Llit_110]
  jmp .L455
  .L454:
  cmp rbx, 3
  jne .L456
  .L454x:
  lea rax, [rip + .Llit_111]
  jmp .L457
  .L456:
  cmp rbx, 2
  jne .L458
  .L456x:
  lea rax, [rip + .Llit_112]
  jmp .L459
  .L458:
  cmp rbx, 1
  jne .L460
  .L458x:
  lea rax, [rip + .Llit_113]
  jmp .L461
  .L460:
  test rbx, rbx
  jne .L462
  .L460x:
  lea rax, [rip + .Llit_114]
  jmp .L463
  .L462:
  call rt_trap_impossible
  .L463:
  .L461:
  .L459:
  .L457:
  .L455:
  .L453:
  .L451:
  .L449:
  .L447:
  .L445:
  .L443:
  .L441:
  .L439:
  .L437:
  .L435:
  .L433:
  .L431:
  .L429:
  .L427:
  .L425:
  .L423:
  .L421:
  .L419:
  .L417:
  .L415:
  .L413:
  .L411:
  .L409:
  .L407:
  .L405:
  .L403:
  .L401:
  .L399:
  .L397:
  .L395:
  .L393:
  .L391:
  .L389:
  .L387:
  .L385:
  .L383:
  .L381:
  .L379:
  .L377:
  .L375:
  .L373:
  .L371:
  .L369:
  .L367:
  .L365:
  .L363:
  .L361:
  .L359:
  .L357:
  .L355:
  .L353:
  .L351:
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
  .L307:
  .L305:
  .L303:
  .L301:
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
  .L257:
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcDesc:
  mov rax, 1288
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L464:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 114
  jne .L465
  lea rax, [rip + .Llit_115]
  jmp .L466
  .L465:
  cmp rbx, 113
  jne .L467
  .L465x:
  lea rax, [rip + .Llit_116]
  jmp .L468
  .L467:
  cmp rbx, 112
  jne .L469
  .L467x:
  lea rax, [rip + .Llit_117]
  jmp .L470
  .L469:
  cmp rbx, 111
  jne .L471
  .L469x:
  lea rax, [rip + .Llit_118]
  jmp .L472
  .L471:
  cmp rbx, 110
  jne .L473
  .L471x:
  lea rax, [rip + .Llit_119]
  jmp .L474
  .L473:
  cmp rbx, 109
  jne .L475
  .L473x:
  lea rax, [rip + .Llit_120]
  jmp .L476
  .L475:
  cmp rbx, 108
  jne .L477
  .L475x:
  lea rax, [rip + .Llit_121]
  jmp .L478
  .L477:
  cmp rbx, 107
  jne .L479
  .L477x:
  lea rax, [rip + .Llit_122]
  jmp .L480
  .L479:
  cmp rbx, 106
  jne .L481
  .L479x:
  lea rax, [rip + .Llit_123]
  jmp .L482
  .L481:
  cmp rbx, 105
  jne .L483
  .L481x:
  lea rax, [rip + .Llit_124]
  jmp .L484
  .L483:
  cmp rbx, 104
  jne .L485
  .L483x:
  lea rax, [rip + .Llit_125]
  jmp .L486
  .L485:
  cmp rbx, 103
  jne .L487
  .L485x:
  lea rax, [rip + .Llit_126]
  jmp .L488
  .L487:
  cmp rbx, 102
  jne .L489
  .L487x:
  lea rax, [rip + .Llit_127]
  jmp .L490
  .L489:
  cmp rbx, 101
  jne .L491
  .L489x:
  lea rax, [rip + .Llit_128]
  jmp .L492
  .L491:
  cmp rbx, 100
  jne .L493
  .L491x:
  lea rax, [rip + .Llit_129]
  jmp .L494
  .L493:
  cmp rbx, 99
  jne .L495
  .L493x:
  lea rax, [rip + .Llit_130]
  jmp .L496
  .L495:
  cmp rbx, 98
  jne .L497
  .L495x:
  lea rax, [rip + .Llit_131]
  jmp .L498
  .L497:
  cmp rbx, 97
  jne .L499
  .L497x:
  lea rax, [rip + .Llit_132]
  jmp .L500
  .L499:
  cmp rbx, 96
  jne .L501
  .L499x:
  lea rax, [rip + .Llit_133]
  jmp .L502
  .L501:
  cmp rbx, 95
  jne .L503
  .L501x:
  lea rax, [rip + .Llit_134]
  jmp .L504
  .L503:
  cmp rbx, 94
  jne .L505
  .L503x:
  lea rax, [rip + .Llit_135]
  jmp .L506
  .L505:
  cmp rbx, 93
  jne .L507
  .L505x:
  lea rax, [rip + .Llit_136]
  jmp .L508
  .L507:
  cmp rbx, 92
  jne .L509
  .L507x:
  lea rax, [rip + .Llit_137]
  jmp .L510
  .L509:
  cmp rbx, 91
  jne .L511
  .L509x:
  lea rax, [rip + .Llit_138]
  jmp .L512
  .L511:
  cmp rbx, 90
  jne .L513
  .L511x:
  lea rax, [rip + .Llit_139]
  jmp .L514
  .L513:
  cmp rbx, 89
  jne .L515
  .L513x:
  lea rax, [rip + .Llit_140]
  jmp .L516
  .L515:
  cmp rbx, 88
  jne .L517
  .L515x:
  lea rax, [rip + .Llit_141]
  jmp .L518
  .L517:
  cmp rbx, 87
  jne .L519
  .L517x:
  lea rax, [rip + .Llit_142]
  jmp .L520
  .L519:
  cmp rbx, 86
  jne .L521
  .L519x:
  lea rax, [rip + .Llit_143]
  jmp .L522
  .L521:
  cmp rbx, 85
  jne .L523
  .L521x:
  lea rax, [rip + .Llit_144]
  jmp .L524
  .L523:
  cmp rbx, 84
  jne .L525
  .L523x:
  lea rax, [rip + .Llit_145]
  jmp .L526
  .L525:
  cmp rbx, 83
  jne .L527
  .L525x:
  lea rax, [rip + .Llit_146]
  jmp .L528
  .L527:
  cmp rbx, 82
  jne .L529
  .L527x:
  lea rax, [rip + .Llit_147]
  jmp .L530
  .L529:
  cmp rbx, 81
  jne .L531
  .L529x:
  lea rax, [rip + .Llit_148]
  jmp .L532
  .L531:
  cmp rbx, 80
  jne .L533
  .L531x:
  lea rax, [rip + .Llit_149]
  jmp .L534
  .L533:
  cmp rbx, 79
  jne .L535
  .L533x:
  lea rax, [rip + .Llit_150]
  jmp .L536
  .L535:
  cmp rbx, 78
  jne .L537
  .L535x:
  lea rax, [rip + .Llit_151]
  jmp .L538
  .L537:
  cmp rbx, 77
  jne .L539
  .L537x:
  lea rax, [rip + .Llit_152]
  jmp .L540
  .L539:
  cmp rbx, 76
  jne .L541
  .L539x:
  lea rax, [rip + .Llit_153]
  jmp .L542
  .L541:
  cmp rbx, 75
  jne .L543
  .L541x:
  lea rax, [rip + .Llit_154]
  jmp .L544
  .L543:
  cmp rbx, 74
  jne .L545
  .L543x:
  lea rax, [rip + .Llit_155]
  jmp .L546
  .L545:
  cmp rbx, 73
  jne .L547
  .L545x:
  lea rax, [rip + .Llit_156]
  jmp .L548
  .L547:
  cmp rbx, 72
  jne .L549
  .L547x:
  lea rax, [rip + .Llit_157]
  jmp .L550
  .L549:
  cmp rbx, 71
  jne .L551
  .L549x:
  lea rax, [rip + .Llit_158]
  jmp .L552
  .L551:
  cmp rbx, 70
  jne .L553
  .L551x:
  lea rax, [rip + .Llit_159]
  jmp .L554
  .L553:
  cmp rbx, 69
  jne .L555
  .L553x:
  lea rax, [rip + .Llit_160]
  jmp .L556
  .L555:
  cmp rbx, 68
  jne .L557
  .L555x:
  lea rax, [rip + .Llit_161]
  jmp .L558
  .L557:
  cmp rbx, 67
  jne .L559
  .L557x:
  lea rax, [rip + .Llit_162]
  jmp .L560
  .L559:
  cmp rbx, 66
  jne .L561
  .L559x:
  lea rax, [rip + .Llit_163]
  jmp .L562
  .L561:
  cmp rbx, 65
  jne .L563
  .L561x:
  lea rax, [rip + .Llit_164]
  jmp .L564
  .L563:
  cmp rbx, 64
  jne .L565
  .L563x:
  lea rax, [rip + .Llit_165]
  jmp .L566
  .L565:
  cmp rbx, 63
  jne .L567
  .L565x:
  lea rax, [rip + .Llit_166]
  jmp .L568
  .L567:
  cmp rbx, 62
  jne .L569
  .L567x:
  lea rax, [rip + .Llit_167]
  jmp .L570
  .L569:
  cmp rbx, 61
  jne .L571
  .L569x:
  lea rax, [rip + .Llit_168]
  jmp .L572
  .L571:
  cmp rbx, 60
  jne .L573
  .L571x:
  lea rax, [rip + .Llit_169]
  jmp .L574
  .L573:
  cmp rbx, 59
  jne .L575
  .L573x:
  lea rax, [rip + .Llit_170]
  jmp .L576
  .L575:
  cmp rbx, 58
  jne .L577
  .L575x:
  lea rax, [rip + .Llit_171]
  jmp .L578
  .L577:
  cmp rbx, 57
  jne .L579
  .L577x:
  lea rax, [rip + .Llit_172]
  jmp .L580
  .L579:
  cmp rbx, 56
  jne .L581
  .L579x:
  lea rax, [rip + .Llit_173]
  jmp .L582
  .L581:
  cmp rbx, 55
  jne .L583
  .L581x:
  lea rax, [rip + .Llit_174]
  jmp .L584
  .L583:
  cmp rbx, 54
  jne .L585
  .L583x:
  lea rax, [rip + .Llit_175]
  jmp .L586
  .L585:
  cmp rbx, 53
  jne .L587
  .L585x:
  lea rax, [rip + .Llit_176]
  jmp .L588
  .L587:
  cmp rbx, 52
  jne .L589
  .L587x:
  lea rax, [rip + .Llit_177]
  jmp .L590
  .L589:
  cmp rbx, 51
  jne .L591
  .L589x:
  lea rax, [rip + .Llit_178]
  jmp .L592
  .L591:
  cmp rbx, 50
  jne .L593
  .L591x:
  lea rax, [rip + .Llit_179]
  jmp .L594
  .L593:
  cmp rbx, 49
  jne .L595
  .L593x:
  lea rax, [rip + .Llit_180]
  jmp .L596
  .L595:
  cmp rbx, 48
  jne .L597
  .L595x:
  lea rax, [rip + .Llit_181]
  jmp .L598
  .L597:
  cmp rbx, 47
  jne .L599
  .L597x:
  lea rax, [rip + .Llit_182]
  jmp .L600
  .L599:
  cmp rbx, 46
  jne .L601
  .L599x:
  lea rax, [rip + .Llit_183]
  jmp .L602
  .L601:
  cmp rbx, 45
  jne .L603
  .L601x:
  lea rax, [rip + .Llit_184]
  jmp .L604
  .L603:
  cmp rbx, 44
  jne .L605
  .L603x:
  lea rax, [rip + .Llit_185]
  jmp .L606
  .L605:
  cmp rbx, 43
  jne .L607
  .L605x:
  lea rax, [rip + .Llit_186]
  jmp .L608
  .L607:
  cmp rbx, 42
  jne .L609
  .L607x:
  lea rax, [rip + .Llit_187]
  jmp .L610
  .L609:
  cmp rbx, 41
  jne .L611
  .L609x:
  lea rax, [rip + .Llit_188]
  jmp .L612
  .L611:
  cmp rbx, 40
  jne .L613
  .L611x:
  lea rax, [rip + .Llit_189]
  jmp .L614
  .L613:
  cmp rbx, 39
  jne .L615
  .L613x:
  lea rax, [rip + .Llit_190]
  jmp .L616
  .L615:
  cmp rbx, 38
  jne .L617
  .L615x:
  lea rax, [rip + .Llit_191]
  jmp .L618
  .L617:
  cmp rbx, 37
  jne .L619
  .L617x:
  lea rax, [rip + .Llit_192]
  jmp .L620
  .L619:
  cmp rbx, 36
  jne .L621
  .L619x:
  lea rax, [rip + .Llit_193]
  jmp .L622
  .L621:
  cmp rbx, 35
  jne .L623
  .L621x:
  lea rax, [rip + .Llit_194]
  jmp .L624
  .L623:
  cmp rbx, 34
  jne .L625
  .L623x:
  lea rax, [rip + .Llit_195]
  jmp .L626
  .L625:
  cmp rbx, 33
  jne .L627
  .L625x:
  lea rax, [rip + .Llit_196]
  jmp .L628
  .L627:
  cmp rbx, 32
  jne .L629
  .L627x:
  lea rax, [rip + .Llit_197]
  jmp .L630
  .L629:
  cmp rbx, 31
  jne .L631
  .L629x:
  lea rax, [rip + .Llit_198]
  jmp .L632
  .L631:
  cmp rbx, 30
  jne .L633
  .L631x:
  lea rax, [rip + .Llit_199]
  jmp .L634
  .L633:
  cmp rbx, 29
  jne .L635
  .L633x:
  lea rax, [rip + .Llit_200]
  jmp .L636
  .L635:
  cmp rbx, 28
  jne .L637
  .L635x:
  lea rax, [rip + .Llit_201]
  jmp .L638
  .L637:
  cmp rbx, 27
  jne .L639
  .L637x:
  lea rax, [rip + .Llit_202]
  jmp .L640
  .L639:
  cmp rbx, 26
  jne .L641
  .L639x:
  lea rax, [rip + .Llit_203]
  jmp .L642
  .L641:
  cmp rbx, 25
  jne .L643
  .L641x:
  lea rax, [rip + .Llit_204]
  jmp .L644
  .L643:
  cmp rbx, 24
  jne .L645
  .L643x:
  lea rax, [rip + .Llit_205]
  jmp .L646
  .L645:
  cmp rbx, 23
  jne .L647
  .L645x:
  lea rax, [rip + .Llit_206]
  jmp .L648
  .L647:
  cmp rbx, 22
  jne .L649
  .L647x:
  lea rax, [rip + .Llit_207]
  jmp .L650
  .L649:
  cmp rbx, 21
  jne .L651
  .L649x:
  lea rax, [rip + .Llit_208]
  jmp .L652
  .L651:
  cmp rbx, 20
  jne .L653
  .L651x:
  lea rax, [rip + .Llit_209]
  jmp .L654
  .L653:
  cmp rbx, 19
  jne .L655
  .L653x:
  lea rax, [rip + .Llit_210]
  jmp .L656
  .L655:
  cmp rbx, 18
  jne .L657
  .L655x:
  lea rax, [rip + .Llit_211]
  jmp .L658
  .L657:
  cmp rbx, 17
  jne .L659
  .L657x:
  lea rax, [rip + .Llit_212]
  jmp .L660
  .L659:
  cmp rbx, 16
  jne .L661
  .L659x:
  lea rax, [rip + .Llit_213]
  jmp .L662
  .L661:
  cmp rbx, 15
  jne .L663
  .L661x:
  lea rax, [rip + .Llit_214]
  jmp .L664
  .L663:
  cmp rbx, 14
  jne .L665
  .L663x:
  lea rax, [rip + .Llit_215]
  jmp .L666
  .L665:
  cmp rbx, 13
  jne .L667
  .L665x:
  lea rax, [rip + .Llit_216]
  jmp .L668
  .L667:
  cmp rbx, 12
  jne .L669
  .L667x:
  lea rax, [rip + .Llit_217]
  jmp .L670
  .L669:
  cmp rbx, 11
  jne .L671
  .L669x:
  lea rax, [rip + .Llit_218]
  jmp .L672
  .L671:
  cmp rbx, 10
  jne .L673
  .L671x:
  lea rax, [rip + .Llit_219]
  jmp .L674
  .L673:
  cmp rbx, 9
  jne .L675
  .L673x:
  lea rax, [rip + .Llit_220]
  jmp .L676
  .L675:
  cmp rbx, 8
  jne .L677
  .L675x:
  lea rax, [rip + .Llit_221]
  jmp .L678
  .L677:
  cmp rbx, 7
  jne .L679
  .L677x:
  lea rax, [rip + .Llit_222]
  jmp .L680
  .L679:
  cmp rbx, 6
  jne .L681
  .L679x:
  lea rax, [rip + .Llit_223]
  jmp .L682
  .L681:
  cmp rbx, 5
  jne .L683
  .L681x:
  lea rax, [rip + .Llit_224]
  jmp .L684
  .L683:
  cmp rbx, 4
  jne .L685
  .L683x:
  lea rax, [rip + .Llit_225]
  jmp .L686
  .L685:
  cmp rbx, 3
  jne .L687
  .L685x:
  lea rax, [rip + .Llit_226]
  jmp .L688
  .L687:
  cmp rbx, 2
  jne .L689
  .L687x:
  lea rax, [rip + .Llit_227]
  jmp .L690
  .L689:
  cmp rbx, 1
  jne .L691
  .L689x:
  lea rax, [rip + .Llit_228]
  jmp .L692
  .L691:
  test rbx, rbx
  jne .L693
  .L691x:
  lea rax, [rip + .Llit_229]
  jmp .L694
  .L693:
  call rt_trap_impossible
  .L694:
  .L692:
  .L690:
  .L688:
  .L686:
  .L684:
  .L682:
  .L680:
  .L678:
  .L676:
  .L674:
  .L672:
  .L670:
  .L668:
  .L666:
  .L664:
  .L662:
  .L660:
  .L658:
  .L656:
  .L654:
  .L652:
  .L650:
  .L648:
  .L646:
  .L644:
  .L642:
  .L640:
  .L638:
  .L636:
  .L634:
  .L632:
  .L630:
  .L628:
  .L626:
  .L624:
  .L622:
  .L620:
  .L618:
  .L616:
  .L614:
  .L612:
  .L610:
  .L608:
  .L606:
  .L604:
  .L602:
  .L600:
  .L598:
  .L596:
  .L594:
  .L592:
  .L590:
  .L588:
  .L586:
  .L584:
  .L582:
  .L580:
  .L578:
  .L576:
  .L574:
  .L572:
  .L570:
  .L568:
  .L566:
  .L564:
  .L562:
  .L560:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_allTcCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_allTcCodes:
  mov rax, 1289
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Elab_x36_46_x36_TcCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll_lam695
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll_lam695:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcDesc
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll:
  mov rax, 1290
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll_lam695_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_allTcCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg:
  mov rax, 1291
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L696:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCodeText
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTemplate
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_mkDiag
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr:
  mov rax, 1292
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L697:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_withDiagSpan
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0:
  mov rax, 1293
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L698:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1:
  mov rax, 1294
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L699:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2:
  mov rax, 1295
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L700:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_array_empty
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0NoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0NoLoc:
  mov rax, 1296
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L701:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_array_empty
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc:
  mov rax, 1297
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L702:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_array_empty
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2NoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2NoLoc:
  mov rax, 1298
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L703:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_array_empty
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTypeMismatch
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTypeMismatch:
  mov rax, 1299
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L704:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + .Llit_230]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-176], rdx
  lea rax, [rip + .Llit_231]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 99
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_array_empty
  mov qword ptr [rbp-272], rax
  mov rax, 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withTrace
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withTrace
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_withDiagSpan
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTypeMismatchNoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTypeMismatchNoLoc:
  mov rax, 1300
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L705:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + .Llit_230]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-160], rdx
  lea rax, [rip + .Llit_231]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-216], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 99
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_array_empty
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-280], rax
  mov rax, 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withTrace
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withTrace
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr3
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr3:
  mov rax, 1301
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L706:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_array_empty
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_coverageCandidate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_coverageCandidate:
  mov rax, 1302
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L707:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_232]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_coverageCandidate
vuna_gv_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_coverageCandidate:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_coverageCandidate
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCoverageMissing
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcCoverageMissing:
  mov rax, 1303
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L708:
  lea rax, [rip + .Llit_233]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_join
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_coverageCandidate_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_array_empty
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_withDiagSpan
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
