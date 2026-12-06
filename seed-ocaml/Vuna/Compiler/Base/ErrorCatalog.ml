open Vuna_runtime
# 84 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let v_codeDomain = (fun (code : string) -> (match ((B_dData_dString.v_split "_") code) with
  | B_dData_dList.C_List_Nil -> code
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let v_diagPhaseOf = (fun (mc0 : string) -> (if (mc0 = "LX") then "lex" else (if (mc0 = "PS") then "parse" else (if (mc0 = "RN") then "resolve" else (if (mc0 = "LD") then "load" else (if (mc0 = "PKG") then "package" else (if (mc0 = "TC") then "elab" else (if (mc0 = "CG") then "codegen" else (if (mc0 = "IC") then "internal" else (if (mc0 = "UN") then "usage" else (if (mc0 = "LN") then "lint" else (if (mc0 = "FX") then "effect" else "tool"))))))))))))

# 106 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let v_diagCategoryOf = (fun (mc0 : string) -> (if (mc0 = "LX") then "syntax" else (if (mc0 = "PS") then "syntax" else (if (mc0 = "RN") then "resolve" else (if (mc0 = "LD") then "package" else (if (mc0 = "PKG") then "package" else (if (mc0 = "TC") then "types" else (if (mc0 = "CG") then "codegen" else (if (mc0 = "IC") then "internal" else (if (mc0 = "UN") then "quantity" else (if (mc0 = "LN") then "style" else (if (mc0 = "FX") then "effects" else "tool"))))))))))))

# 121 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let v_diagSeverityOf = (fun (mc0 : string) -> (if (mc0 = "UN") then "warning" else (if (mc0 = "LN") then "warning" else "error")))

# 132 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_tcDescPairs = (fun (mc0 : Base_dErrorCatalog_dElab.t_TcEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__2).Base_dErrorCatalog_dElab.f_TcEntry_tcEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__2).Base_dErrorCatalog_dElab.f_TcEntry_tcEntryDesc }, (v_tcDescPairs dtb__3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_cgDescPairs = (fun (mc0 : Base_dErrorCatalog_dCodegen.t_CgEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__4).Base_dErrorCatalog_dCodegen.f_CgEntry_cgEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__4).Base_dErrorCatalog_dCodegen.f_CgEntry_cgEntryDesc }, (v_cgDescPairs dtb__5)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_icDescPairs = (fun (mc0 : Base_dErrorCatalog_dInternal.t_IcEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__6).Base_dErrorCatalog_dInternal.f_IcEntry_icEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__6).Base_dErrorCatalog_dInternal.f_IcEntry_icEntryDesc }, (v_icDescPairs dtb__7)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_lexDescPairs = (fun (mc0 : Base_dErrorCatalog_dLexParse.t_LexEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__8).Base_dErrorCatalog_dLexParse.f_LexEntry_lexEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__8).Base_dErrorCatalog_dLexParse.f_LexEntry_lexEntryDesc }, (v_lexDescPairs dtb__9)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_psDescPairs = (fun (mc0 : Base_dErrorCatalog_dLexParse.t_PsEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__10).Base_dErrorCatalog_dLexParse.f_PsEntry_psEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__10).Base_dErrorCatalog_dLexParse.f_PsEntry_psEntryDesc }, (v_psDescPairs dtb__11)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_rnDescPairs = (fun (mc0 : Base_dErrorCatalog_dResolve.t_RnEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__12).Base_dErrorCatalog_dResolve.f_RnEntry_rnEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__12).Base_dErrorCatalog_dResolve.f_RnEntry_rnEntryDesc }, (v_rnDescPairs dtb__13)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_pkgDescPairs = (fun (mc0 : Base_dErrorCatalog_dPackage.t_PkgEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__14).Base_dErrorCatalog_dPackage.f_PkgEntry_pkgEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__14).Base_dErrorCatalog_dPackage.f_PkgEntry_pkgEntryDesc }, (v_pkgDescPairs dtb__15)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_warnDescPairs = (fun (mc0 : Base_dErrorCatalog_dUsage.t_WarnEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__16).Base_dErrorCatalog_dUsage.f_WarnEntry_warnEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__16).Base_dErrorCatalog_dUsage.f_WarnEntry_warnEntryDesc }, (v_warnDescPairs dtb__17)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let[@tail_mod_cons] rec v_ldDescPairs = (fun (mc0 : Base_dErrorCatalog_dLoad.t_LdEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__18).Base_dErrorCatalog_dLoad.f_LdEntry_ldEntryCode; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__18).Base_dErrorCatalog_dLoad.f_LdEntry_ldEntryDesc }, (v_ldDescPairs dtb__19)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let v_allDescPairs = ((B_dData_dList.v_append (v_tcDescPairs Base_dErrorCatalog_dElab.v_tcAll)) ((B_dData_dList.v_append (v_cgDescPairs Base_dErrorCatalog_dCodegen.v_cgAll)) ((B_dData_dList.v_append (v_icDescPairs Base_dErrorCatalog_dInternal.v_icAll)) ((B_dData_dList.v_append (v_lexDescPairs Base_dErrorCatalog_dLexParse.v_lexAll)) ((B_dData_dList.v_append (v_psDescPairs Base_dErrorCatalog_dLexParse.v_psAll)) ((B_dData_dList.v_append (v_rnDescPairs Base_dErrorCatalog_dResolve.v_rnAll)) ((B_dData_dList.v_append (v_pkgDescPairs Base_dErrorCatalog_dPackage.v_pkgAll)) ((B_dData_dList.v_append (v_warnDescPairs Base_dErrorCatalog_dUsage.v_warnAll)) (v_ldDescPairs Base_dErrorCatalog_dLoad.v_ldAll)))))))))

# 184 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let rec v_lookupDesc = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__20 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 } -> (if (dtb__22 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__23)) else ((v_lookupDesc mc0) dtb__21))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Base/ErrorCatalog.vuna"
let v_diagDescOf = (fun (code : string) -> ((v_lookupDesc code) v_allDescPairs))
