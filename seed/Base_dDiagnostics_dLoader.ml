open Vuna_runtime
type t_LdDiag = C_LdDiag_EntryFileNotFound of (string) | C_LdDiag_ImportCycle of (string) | C_LdDiag_InvalidModuleName of (string) | C_LdDiag_ModuleHeaderInEntryFile of (string) | C_LdDiag_ModuleHeaderInEntrySource of (string) | C_LdDiag_ReservedEntryModule of (string) | C_LdDiag_ModuleNotFound of (string) * (string) | C_LdDiag_ModuleNotExported of (string) * (string) | C_LdDiag_LayerViolation
and t_LdEntry = { f_LdEntry_ldEntryCode : string; f_LdEntry_ldEntryTemplate : string; f_LdEntry_ldEntryDesc : string }

# 65 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldCode = (fun (mc0 : t_LdDiag) -> (match mc0 with
  | C_LdDiag_LayerViolation -> "LD_LayerViolation"
  | C_LdDiag_ModuleNotExported (dtb__0, dtb__1) -> "LD_ModuleNotExported"
  | C_LdDiag_ModuleNotFound (dtb__2, dtb__3) -> "LD_ModuleNotFound"
  | C_LdDiag_ReservedEntryModule (dtb__4) -> "LD_ReservedEntryModule"
  | C_LdDiag_ModuleHeaderInEntrySource (dtb__5) -> "LD_ModuleHeaderInEntrySource"
  | C_LdDiag_ModuleHeaderInEntryFile (dtb__6) -> "LD_ModuleHeaderInEntryFile"
  | C_LdDiag_InvalidModuleName (dtb__7) -> "LD_InvalidModuleName"
  | C_LdDiag_ImportCycle (dtb__8) -> "LD_ImportCycle"
  | C_LdDiag_EntryFileNotFound (dtb__9) -> "LD_EntryFileNotFound"
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldTemplate = (fun (mc0 : t_LdDiag) -> (match mc0 with
  | C_LdDiag_LayerViolation -> "module <0> (layer <2>) cannot import <1> (layer <3>)"
  | C_LdDiag_ModuleNotExported (dtb__10, dtb__11) -> "module <0> is not exported by package <1>"
  | C_LdDiag_ModuleNotFound (dtb__12, dtb__13) -> "cannot find module <0> (roots: <1>)"
  | C_LdDiag_ReservedEntryModule (dtb__14) -> "module name <0> is reserved for the package entry"
  | C_LdDiag_ModuleHeaderInEntrySource (dtb__15) -> "module header is not supported in the entry source (<0>)"
  | C_LdDiag_ModuleHeaderInEntryFile (dtb__16) -> "module header is not supported in the entry file (<0>)"
  | C_LdDiag_InvalidModuleName (dtb__17) -> "invalid module name: <0>"
  | C_LdDiag_ImportCycle (dtb__18) -> "import cycle: <0>"
  | C_LdDiag_EntryFileNotFound (dtb__19) -> "entry file not found: <0>"
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldAll = (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_EntryFileNotFound (""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_EntryFileNotFound (""))); f_LdEntry_ldEntryDesc = "\229\133\165\229\143\163\230\150\135\228\187\182\228\184\141\229\173\152\229\156\168" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_ImportCycle (""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_ImportCycle (""))); f_LdEntry_ldEntryDesc = "\229\175\188\229\133\165\229\190\170\231\142\175" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_InvalidModuleName (""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_InvalidModuleName (""))); f_LdEntry_ldEntryDesc = "\233\157\158\230\179\149\230\168\161\229\157\151\229\144\141" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_ModuleHeaderInEntryFile (""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_ModuleHeaderInEntryFile (""))); f_LdEntry_ldEntryDesc = "\229\133\165\229\143\163\230\150\135\228\187\182\228\184\141\229\133\129\232\174\184\232\191\153\231\167\141\230\168\161\229\157\151\229\164\180" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_ModuleHeaderInEntrySource (""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_ModuleHeaderInEntrySource (""))); f_LdEntry_ldEntryDesc = "\229\133\165\229\143\163\230\186\144\231\160\129\228\184\141\229\133\129\232\174\184\230\168\161\229\157\151\229\164\180" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_ReservedEntryModule (""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_ReservedEntryModule (""))); f_LdEntry_ldEntryDesc = "\229\133\165\229\143\163\230\168\161\229\157\151\229\144\141\228\191\157\231\149\153\231\187\153\229\133\165\229\143\163" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_ModuleNotFound ("", ""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_ModuleNotFound ("", ""))); f_LdEntry_ldEntryDesc = "\230\168\161\229\157\151\230\156\170\230\137\190\229\136\176" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode (C_LdDiag_ModuleNotExported ("", ""))); f_LdEntry_ldEntryTemplate = (v_ldTemplate (C_LdDiag_ModuleNotExported ("", ""))); f_LdEntry_ldEntryDesc = "\230\168\161\229\157\151\230\156\170\232\162\171\229\140\133\229\175\188\229\135\186" }, (B_dData_dList.C_List__x58__x58_ ({ f_LdEntry_ldEntryCode = (v_ldCode C_LdDiag_LayerViolation); f_LdEntry_ldEntryTemplate = (v_ldTemplate C_LdDiag_LayerViolation); f_LdEntry_ldEntryDesc = "\232\183\168\229\177\130\229\175\188\229\133\165" }, B_dData_dList.C_List_Nil))))))))))))))))))

# 122 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldMsg = (fun (e : t_LdDiag) (args : string B_dData_dVec.t_Vec) -> (((((Base_dDiagnostics_dCommon.v_mkDiag Base_dDiag.C_Severity_SevError) Base_dDiag.C_Phase_PhLoad) Base_dDiag.C_Category_CatPackage) (v_ldCode e)) ((Base_dDiagnostics_dCommon.v_diagBody (v_ldTemplate e)) args)))

# 125 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr = (fun (e : t_LdDiag) (args : string B_dData_dVec.t_Vec) -> (Base_dDiag.C_Check_ErrC (((v_ldMsg e) args))))

# 129 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr0 = (fun (e : t_LdDiag) -> ((v_ldErr e) B_dData_dVec.C_Vec_Nil))

# 133 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr1 = (fun (e : t_LdDiag) (a0 : string) -> ((v_ldErr e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil))))

# 137 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr4 = (fun (e : t_LdDiag) (a0 : string) (a1 : string) (a2 : string) (a3 : string) -> ((v_ldErr e) (B_dData_dVec.C_Vec__x58__x58_ (a0, (B_dData_dVec.C_Vec__x58__x58_ (a1, (B_dData_dVec.C_Vec__x58__x58_ (a2, (B_dData_dVec.C_Vec__x58__x58_ (a3, B_dData_dVec.C_Vec_Nil))))))))))

# 141 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr2 = (fun (e : t_LdDiag) (a0 : string) (a1 : string) -> ((v_ldErr e) (B_dData_dVec.C_Vec__x58__x58_ (a0, (B_dData_dVec.C_Vec__x58__x58_ (a1, B_dData_dVec.C_Vec_Nil))))))

# 88 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldEntryCode = (fun (p : t_LdEntry) -> (match p with
  | { f_LdEntry_ldEntryCode = dtb__20; f_LdEntry_ldEntryTemplate = dtb__21; f_LdEntry_ldEntryDesc = dtb__22 } -> dtb__20
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldEntryTemplate = (fun (p : t_LdEntry) -> (match p with
  | { f_LdEntry_ldEntryCode = dtb__23; f_LdEntry_ldEntryTemplate = dtb__24; f_LdEntry_ldEntryDesc = dtb__25 } -> dtb__24
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldEntryDesc = (fun (p : t_LdEntry) -> (match p with
  | { f_LdEntry_ldEntryCode = dtb__26; f_LdEntry_ldEntryTemplate = dtb__27; f_LdEntry_ldEntryDesc = dtb__28 } -> dtb__28
  | _ -> failwith "DT: impossible branch"
))
