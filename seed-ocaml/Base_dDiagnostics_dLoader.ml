open Vuna_runtime
type t_LdDiag = C_LdDiag_EntryFileNotFound of (string) | C_LdDiag_ImportCycle of (string) | C_LdDiag_InvalidModuleName of (string) | C_LdDiag_ModuleHeaderInEntryFile of (string) | C_LdDiag_ModuleHeaderInEntrySource of (string) | C_LdDiag_ReservedEntryModule of (string) | C_LdDiag_ModuleNotFound of (string) * (string) | C_LdDiag_ModuleNotExported of (string) * (string) | C_LdDiag_LayerViolation
and t_LdCode = C_LdCode_LD_uEntryFileNotFound | C_LdCode_LD_uImportCycle | C_LdCode_LD_uInvalidModuleName | C_LdCode_LD_uModuleHeaderInEntryFile | C_LdCode_LD_uModuleHeaderInEntrySource | C_LdCode_LD_uReservedEntryModule | C_LdCode_LD_uModuleNotFound | C_LdCode_LD_uModuleNotExported | C_LdCode_LD_uLayerViolation
and t_LdEntry = { f_LdEntry_ldEntryCode : string; f_LdEntry_ldEntryTemplate : string; f_LdEntry_ldEntryDesc : string }

# 70 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_Show_u0077d73cf424e521_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode = (B_dTrait_dShow.C_Show_Show ((fun sx -> (match sx with
  | C_LdCode_LD_uEntryFileNotFound -> "LD_EntryFileNotFound"
  | C_LdCode_LD_uImportCycle -> "LD_ImportCycle"
  | C_LdCode_LD_uInvalidModuleName -> "LD_InvalidModuleName"
  | C_LdCode_LD_uModuleHeaderInEntryFile -> "LD_ModuleHeaderInEntryFile"
  | C_LdCode_LD_uModuleHeaderInEntrySource -> "LD_ModuleHeaderInEntrySource"
  | C_LdCode_LD_uReservedEntryModule -> "LD_ReservedEntryModule"
  | C_LdCode_LD_uModuleNotFound -> "LD_ModuleNotFound"
  | C_LdCode_LD_uModuleNotExported -> "LD_ModuleNotExported"
  | C_LdCode_LD_uLayerViolation -> "LD_LayerViolation"
  | _ -> failwith "DT: impossible branch"
))))

# 70 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_Enumerate_uddd767253b78d120_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode = (B_dTrait_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uEntryFileNotFound, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uImportCycle, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uInvalidModuleName, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uModuleHeaderInEntryFile, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uModuleHeaderInEntrySource, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uReservedEntryModule, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uModuleNotFound, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uModuleNotExported, (B_dData_dList.C_List__x58__x58_ (C_LdCode_LD_uLayerViolation, B_dData_dList.C_List_Nil))))))))))))))))))))

# 86 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldCodeText = (fun (c : t_LdCode) -> ((B_dTrait_dShow.v_show v_Show_u0077d73cf424e521_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode) c))

# 90 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldCodeOf = (fun (mc0 : t_LdDiag) -> (match mc0 with
  | C_LdDiag_LayerViolation -> C_LdCode_LD_uLayerViolation
  | C_LdDiag_ModuleNotExported (dtb__0, dtb__1) -> C_LdCode_LD_uModuleNotExported
  | C_LdDiag_ModuleNotFound (dtb__2, dtb__3) -> C_LdCode_LD_uModuleNotFound
  | C_LdDiag_ReservedEntryModule (dtb__4) -> C_LdCode_LD_uReservedEntryModule
  | C_LdDiag_ModuleHeaderInEntrySource (dtb__5) -> C_LdCode_LD_uModuleHeaderInEntrySource
  | C_LdDiag_ModuleHeaderInEntryFile (dtb__6) -> C_LdCode_LD_uModuleHeaderInEntryFile
  | C_LdDiag_InvalidModuleName (dtb__7) -> C_LdCode_LD_uInvalidModuleName
  | C_LdDiag_ImportCycle (dtb__8) -> C_LdCode_LD_uImportCycle
  | C_LdDiag_EntryFileNotFound (dtb__9) -> C_LdCode_LD_uEntryFileNotFound
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldCode = (fun (e : t_LdDiag) -> (v_ldCodeText (v_ldCodeOf e)))

# 108 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldTemplate = (fun (mc0 : t_LdCode) -> (match mc0 with
  | C_LdCode_LD_uLayerViolation -> "module <0> (layer <2>) cannot import <1> (layer <3>)"
  | C_LdCode_LD_uModuleNotExported -> "module <0> is not exported by package <1>"
  | C_LdCode_LD_uModuleNotFound -> "cannot find module <0> (roots: <1>)"
  | C_LdCode_LD_uReservedEntryModule -> "module name <0> is reserved for the package entry"
  | C_LdCode_LD_uModuleHeaderInEntrySource -> "module header is not supported in the entry source (<0>)"
  | C_LdCode_LD_uModuleHeaderInEntryFile -> "module header is not supported in the entry file (<0>)"
  | C_LdCode_LD_uInvalidModuleName -> "invalid module name: <0>"
  | C_LdCode_LD_uImportCycle -> "import cycle: <0>"
  | C_LdCode_LD_uEntryFileNotFound -> "entry file not found: <0>"
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldDesc = (fun (mc0 : t_LdCode) -> (match mc0 with
  | C_LdCode_LD_uLayerViolation -> "\232\183\168\229\177\130\229\175\188\229\133\165"
  | C_LdCode_LD_uModuleNotExported -> "\230\168\161\229\157\151\230\156\170\232\162\171\229\140\133\229\175\188\229\135\186"
  | C_LdCode_LD_uModuleNotFound -> "\230\168\161\229\157\151\230\156\170\230\137\190\229\136\176"
  | C_LdCode_LD_uReservedEntryModule -> "\229\133\165\229\143\163\230\168\161\229\157\151\229\144\141\228\191\157\231\149\153\231\187\153\229\133\165\229\143\163"
  | C_LdCode_LD_uModuleHeaderInEntrySource -> "\229\133\165\229\143\163\230\186\144\231\160\129\228\184\141\229\133\129\232\174\184\230\168\161\229\157\151\229\164\180"
  | C_LdCode_LD_uModuleHeaderInEntryFile -> "\229\133\165\229\143\163\230\150\135\228\187\182\228\184\141\229\133\129\232\174\184\232\191\153\231\167\141\230\168\161\229\157\151\229\164\180"
  | C_LdCode_LD_uInvalidModuleName -> "\233\157\158\230\179\149\230\168\161\229\157\151\229\144\141"
  | C_LdCode_LD_uImportCycle -> "\229\175\188\229\133\165\229\190\170\231\142\175"
  | C_LdCode_LD_uEntryFileNotFound -> "\229\133\165\229\143\163\230\150\135\228\187\182\228\184\141\229\173\152\229\156\168"
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_allLdCodes = (B_dTrait_dEnumerate.v_allValues v_Enumerate_uddd767253b78d120_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode)

# 140 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldAll = ((B_dData_dList.v_map (fun (c : t_LdCode) -> { f_LdEntry_ldEntryCode = (v_ldCodeText c); f_LdEntry_ldEntryTemplate = (v_ldTemplate c); f_LdEntry_ldEntryDesc = (v_ldDesc c) })) v_allLdCodes)

# 143 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldMsg = (fun (e : t_LdDiag) (args : string B_dData_dVec.t_Vec) -> (let c = (v_ldCodeOf e) in (((((Base_dDiagnostics_dCommon.v_mkDiag Base_dDiag.C_Severity_SevError) Base_dDiag.C_Phase_PhLoad) Base_dDiag.C_Category_CatPackage) (v_ldCodeText c)) ((Base_dDiagnostics_dCommon.v_diagBody (v_ldTemplate c)) args))))

# 149 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr = (fun (e : t_LdDiag) (args : string B_dData_dVec.t_Vec) -> (Base_dDiag.C_Check_ErrC (((v_ldMsg e) args))))

# 153 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr0 = (fun (e : t_LdDiag) -> ((v_ldErr e) B_dData_dVec.C_Vec_Nil))

# 157 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr1 = (fun (e : t_LdDiag) (a0 : string) -> ((v_ldErr e) (B_dData_dVec.C_Vec__x58__x58_ (a0, B_dData_dVec.C_Vec_Nil))))

# 161 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr4 = (fun (e : t_LdDiag) (a0 : string) (a1 : string) (a2 : string) (a3 : string) -> ((v_ldErr e) (B_dData_dVec.C_Vec__x58__x58_ (a0, (B_dData_dVec.C_Vec__x58__x58_ (a1, (B_dData_dVec.C_Vec__x58__x58_ (a2, (B_dData_dVec.C_Vec__x58__x58_ (a3, B_dData_dVec.C_Vec_Nil))))))))))

# 165 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldErr2 = (fun (e : t_LdDiag) (a0 : string) (a1 : string) -> ((v_ldErr e) (B_dData_dVec.C_Vec__x58__x58_ (a0, (B_dData_dVec.C_Vec__x58__x58_ (a1, B_dData_dVec.C_Vec_Nil))))))

# 131 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldEntryCode = (fun (p : t_LdEntry) -> (match p with
  | { f_LdEntry_ldEntryCode = dtb__10; f_LdEntry_ldEntryTemplate = dtb__11; f_LdEntry_ldEntryDesc = dtb__12 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldEntryTemplate = (fun (p : t_LdEntry) -> (match p with
  | { f_LdEntry_ldEntryCode = dtb__13; f_LdEntry_ldEntryTemplate = dtb__14; f_LdEntry_ldEntryDesc = dtb__15 } -> dtb__14
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Base/Diagnostics/Loader.vuna"
let v_ldEntryDesc = (fun (p : t_LdEntry) -> (match p with
  | { f_LdEntry_ldEntryCode = dtb__16; f_LdEntry_ldEntryTemplate = dtb__17; f_LdEntry_ldEntryDesc = dtb__18 } -> dtb__18
  | _ -> failwith "DT: impossible branch"
))
