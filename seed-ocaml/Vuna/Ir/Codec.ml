open Vuna_runtime
# 32 "Vuna/Ir/Codec.vuna"
let v_encStrs = (fun (xs : string B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) xs) acc))

# 36 "Vuna/Ir/Codec.vuna"
let v_encBools = (fun (xs : bool B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encList Base_dEncoding.v_encBool) xs) acc))

# 40 "Vuna/Ir/Codec.vuna"
let v_decStrs = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) fuel) c))

# 44 "Vuna/Ir/Codec.vuna"
let v_decBools = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decList Base_dEncoding.v_decBool) fuel) c))

# 50 "Vuna/Ir/Codec.vuna"
let v_encSpan = (fun (sp : Base_dLoc.t_Span) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (Base_dLoc.v_spanFile sp)) ((Base_dEncoding.v_encInt (Base_dLoc.v_spanStartLine sp)) ((Base_dEncoding.v_encInt (Base_dLoc.v_spanStartCol sp)) ((Base_dEncoding.v_encInt (Base_dLoc.v_spanEndLine sp)) ((Base_dEncoding.v_encInt (Base_dLoc.v_spanEndCol sp)) ((Base_dEncoding.v_encInt (Base_dLoc.v_spanStartOffset sp)) ((Base_dEncoding.v_encInt (Base_dLoc.v_spanEndOffset sp)) acc))))))))

# 56 "Vuna/Ir/Codec.vuna"
let v_encSpanM = (fun (sp : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encMaybe v_encSpan) sp) acc))

# 79 "Vuna/Ir/Codec.vuna"
let v_decSpan6 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) (sl : int) (sc : int) (el : int) (ec : int) (so : int) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (eo : int) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Base_dLoc.f_Span_spanFile = f; Base_dLoc.f_Span_spanStartLine = sl; Base_dLoc.f_Span_spanStartCol = sc; Base_dLoc.f_Span_spanEndLine = el; Base_dLoc.f_Span_spanEndCol = ec; Base_dLoc.f_Span_spanStartOffset = so; Base_dLoc.f_Span_spanEndOffset = eo }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 75 "Vuna/Ir/Codec.vuna"
let v_decSpan5 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) (sl : int) (sc : int) (el : int) (ec : int) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (so : int) (c1 : Base_dEncoding.t_Cur) -> ((((((((v_decSpan6 fuel) c1) f) sl) sc) el) ec) so))))

# 71 "Vuna/Ir/Codec.vuna"
let v_decSpan4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) (sl : int) (sc : int) (el : int) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (ec : int) (c1 : Base_dEncoding.t_Cur) -> (((((((v_decSpan5 fuel) c1) f) sl) sc) el) ec))))

# 68 "Vuna/Ir/Codec.vuna"
let v_decSpan3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) (sl : int) (sc : int) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (el : int) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decSpan4 fuel) c1) f) sl) sc) el))))

# 65 "Vuna/Ir/Codec.vuna"
let v_decSpan2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) (sl : int) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (sc : int) (c1 : Base_dEncoding.t_Cur) -> (((((v_decSpan3 fuel) c1) f) sl) sc))))

# 62 "Vuna/Ir/Codec.vuna"
let v_decSpan1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (sl : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decSpan2 fuel) c1) f) sl))))

# 59 "Vuna/Ir/Codec.vuna"
let v_decSpan = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (f : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decSpan1 fuel) c1) f))))

# 83 "Vuna/Ir/Codec.vuna"
let v_decSpanM = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decMaybe v_decSpan) fuel) c))

# 89 "Vuna/Ir/Codec.vuna"
let rec v_encIrTy = (fun (fuel : int) (ty : Vuna_dIr_dModel.t_IrTy) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match ty with
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__0) -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encInt dtb__0) acc))
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> ((Base_dEncoding.v_encTag 1) acc)
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> ((Base_dEncoding.v_encTag 2) acc)
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> ((Base_dEncoding.v_encTag 3) acc)
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> ((Base_dEncoding.v_encTag 4) acc)
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> ((Base_dEncoding.v_encTag 5) acc)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__1) -> ((Base_dEncoding.v_encTag 6) (((v_encIrTy (fuel - 1)) dtb__1) acc))
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__2) -> ((Base_dEncoding.v_encTag 7) (((v_encIrTy (fuel - 1)) dtb__2) acc))
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__3, dtb__4) -> ((Base_dEncoding.v_encTag 8) ((Base_dEncoding.v_encStr dtb__3) (((v_encIrTys (fuel - 1)) dtb__4) acc)))
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__5, dtb__6) -> ((Base_dEncoding.v_encTag 9) (((v_encIrTy (fuel - 1)) dtb__5) (((v_encIrTy (fuel - 1)) dtb__6) acc)))
  | _ -> failwith "DT: impossible branch"
)))
# 106 "Vuna/Ir/Codec.vuna"
and v_encIrTys = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", (((v_encIrTysGo fuel) xs) acc))))))))
# 109 "Vuna/Ir/Codec.vuna"
and v_encIrTysGo = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (((v_encIrTy (fuel - 1)) dtb__7) (((v_encIrTysGo (fuel - 1)) dtb__8) acc))
  | _ -> failwith "DT: impossible branch"
)))

# 118 "Vuna/Ir/Codec.vuna"
let v_encIrTyM = (fun (fuel : int) (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match ty with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", acc))
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (B_dData_dList.C_List__x58__x58_ ("1", (((v_encIrTy (fuel - 1)) dtb__9) acc)))
  | _ -> failwith "DT: impossible branch"
)))

# 127 "Vuna/Ir/Codec.vuna"
let rec v_decIrTys = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Base_dEncoding.v_curChar c) = 91) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decListHead (fuel - 1)) c)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrTysGo n) (fuel - 1)) c1) B_dData_dList.C_List_Nil))) else B_dData_dMaybe.C_Maybe_Nothing)))
# 136 "Vuna/Ir/Codec.vuna"
and v_decIrTysGo = (fun (n : int) (fuel : int) (c : Base_dEncoding.t_Cur) (acc : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = c })) else (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (x : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrTysGo (n - 1)) (fuel - 1)) c1) (B_dData_dList.C_List__x58__x58_ (x, acc))))))))
# 145 "Vuna/Ir/Codec.vuna"
and v_decIrTy = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrTyTag tag) (fuel - 1)) c1)))))
# 152 "Vuna/Ir/Codec.vuna"
and v_decIrTyTag = (fun (mc0 : int) (mc1 : int) (mc2 : Base_dEncoding.t_Cur) -> (if (mc0 = 0) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt mc1) mc2)) (fun (i : int) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyVar (i)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))) else (if (mc0 = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyInt; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyStr; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyBool; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else (if (mc0 = 4) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyFloat; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else (if (mc0 = 5) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else (if (mc0 = 6) then (((v_decIrTyWrap (fun _heta0 -> (Vuna_dIr_dModel.C_IrTy_IrTyArray (_heta0)))) mc1) mc2) else (if (mc0 = 7) then (((v_decIrTyWrap (fun _heta0 -> (Vuna_dIr_dModel.C_IrTy_IrTyRef (_heta0)))) mc1) mc2) else (if (mc0 = 8) then ((v_decIrTyData mc1) mc2) else (if (mc0 = 9) then ((v_decIrTyFun mc1) mc2) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))
# 165 "Vuna/Ir/Codec.vuna"
and v_decIrTyWrap = (fun (wrap : (Vuna_dIr_dModel.t_IrTy) -> Vuna_dIr_dModel.t_IrTy) (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (a : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (wrap a); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 168 "Vuna/Ir/Codec.vuna"
and v_decIrTyData = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (f : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrTyData1 fuel) c1) f))))
# 171 "Vuna/Ir/Codec.vuna"
and v_decIrTyData1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (f : string) -> ((Base_dEncoding.v_thenPair ((v_decIrTys fuel) c)) (fun (xs : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyData (f, xs)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 174 "Vuna/Ir/Codec.vuna"
and v_decIrTyFun = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (d : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrTyFun1 fuel) c1) d))))
# 177 "Vuna/Ir/Codec.vuna"
and v_decIrTyFun1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (d : Vuna_dIr_dModel.t_IrTy) -> ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (r : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyFun (d, r)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 180 "Vuna/Ir/Codec.vuna"
let v_decIrTyM = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decMaybe v_decIrTy) fuel) c))

# 186 "Vuna/Ir/Codec.vuna"
let v_encBName = (fun (mc0 : Vuna_dIr_dModel.t_IrBName) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrBName_IrBWild -> ((Base_dEncoding.v_encTag 3) mc1)
  | Vuna_dIr_dModel.C_IrBName_IrBNat (dtb__10) -> ((Base_dEncoding.v_encTag 2) ((Base_dEncoding.v_encInt dtb__10) mc1))
  | Vuna_dIr_dModel.C_IrBName_IrBArm (dtb__11) -> ((Base_dEncoding.v_encTag 1) ((Base_dEncoding.v_encInt dtb__11) mc1))
  | Vuna_dIr_dModel.C_IrBName_IrBUser (dtb__12) -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__12) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Ir/Codec.vuna"
let v_decBNameTag = (fun (mc0 : int) (mc1 : int) (mc2 : Base_dEncoding.t_Cur) -> (if (mc0 = 0) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr mc1) mc2)) (fun (s : string) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrBName_IrBUser (s)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))) else (if (mc0 = 1) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt mc1) mc2)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrBName_IrBArm (n)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))) else (if (mc0 = 2) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt mc1) mc2)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrBName_IrBNat (n)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrBName_IrBWild; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else B_dData_dMaybe.C_Maybe_Nothing)))))

# 192 "Vuna/Ir/Codec.vuna"
let v_decBName = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (c1 : Base_dEncoding.t_Cur) -> (((v_decBNameTag tag) (fuel - 1)) c1)))))

# 206 "Vuna/Ir/Codec.vuna"
let v_encBinder = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encInt (b).Vuna_dIr_dModel.f_IrBinder_irBinderId) ((v_encBName (b).Vuna_dIr_dModel.f_IrBinder_irBinderName) ((Base_dEncoding.v_encBool (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased) (((v_encIrTyM (fuel - 1)) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) acc)))))

# 222 "Vuna/Ir/Codec.vuna"
let v_decBinder2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (id : int) (name : Vuna_dIr_dModel.t_IrBName) (erased : bool) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrBinder_irBinderId = id; Vuna_dIr_dModel.f_IrBinder_irBinderName = name; Vuna_dIr_dModel.f_IrBinder_irBinderErased = erased; Vuna_dIr_dModel.f_IrBinder_irBinderTy = ty }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 218 "Vuna/Ir/Codec.vuna"
let v_decBinder1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (id : int) (name : Vuna_dIr_dModel.t_IrBName) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (erased : bool) (c1 : Base_dEncoding.t_Cur) -> (((((v_decBinder2 fuel) c1) id) name) erased))))

# 215 "Vuna/Ir/Codec.vuna"
let v_decBinder0 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (id : int) -> ((Base_dEncoding.v_thenPair ((v_decBName fuel) c)) (fun (name : Vuna_dIr_dModel.t_IrBName) (c1 : Base_dEncoding.t_Cur) -> ((((v_decBinder1 fuel) c1) id) name))))

# 212 "Vuna/Ir/Codec.vuna"
let v_decBinder = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (id : int) (c1 : Base_dEncoding.t_Cur) -> (((v_decBinder0 fuel) c1) id))))

# 229 "Vuna/Ir/Codec.vuna"
let rec v_encBindersGo = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (((v_encBinder (fuel - 1)) dtb__13) (((v_encBindersGo (fuel - 1)) dtb__14) acc))
  | _ -> failwith "DT: impossible branch"
)))

# 226 "Vuna/Ir/Codec.vuna"
let v_encBinders = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", (((v_encBindersGo fuel) xs) acc))))))))

# 238 "Vuna/Ir/Codec.vuna"
let v_decBinders = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decList v_decBinder) fuel) c))

# 407 "Vuna/Ir/Codec.vuna"
let v_encAppTy = (fun (fuel : int) (ty : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (((Base_dEncoding.v_encMaybe ((Base_dEncoding.v_encPair (v_encIrTy (fuel - 1))) (v_encIrTy (fuel - 1)))) ty) acc)))

# 244 "Vuna/Ir/Codec.vuna"
let rec v_encAlt = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__15; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__16; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__17 } -> (((Base_dEncoding.v_encMaybe ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) Base_dEncoding.v_encStr)) dtb__15) (((v_encBinders (mc0 - 1)) dtb__16) (((v_encIr (mc0 - 1)) dtb__17) mc2)))
  | _ -> failwith "DT: impossible branch"
))
# 261 "Vuna/Ir/Codec.vuna"
and v_encAlts = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", (((v_encAltsGo fuel) xs) acc))))))))
# 264 "Vuna/Ir/Codec.vuna"
and v_encAltsGo = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (((v_encAlt (fuel - 1)) dtb__18) (((v_encAltsGo (fuel - 1)) dtb__19) acc))
  | _ -> failwith "DT: impossible branch"
)))
# 291 "Vuna/Ir/Codec.vuna"
and v_encAltM = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match a with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", acc))
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (B_dData_dList.C_List__x58__x58_ ("1", (((v_encAlt (fuel - 1)) dtb__20) acc)))
  | _ -> failwith "DT: impossible branch"
)))
# 313 "Vuna/Ir/Codec.vuna"
and v_encFields = (fun (fuel : int) (xs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", (((v_encFieldsGo fuel) xs) acc))))))))
# 316 "Vuna/Ir/Codec.vuna"
and v_encFieldsGo = (fun (fuel : int) (xs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (let nd_uscrut3 = xs in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__21 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__24 } -> ((Base_dEncoding.v_encStr dtb__23) (((v_encIr (fuel - 1)) dtb__24) (((v_encFieldsGo (fuel - 1)) dtb__22) acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> acc
  | _ -> failwith "DT: impossible branch"
))))
# 347 "Vuna/Ir/Codec.vuna"
and v_encIr = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (((v_encIrCases fuel) ir) acc)))
# 350 "Vuna/Ir/Codec.vuna"
and v_encIrCases = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__25, dtb__26, dtb__27, dtb__28, dtb__29) -> ((Base_dEncoding.v_encTag 21) ((Base_dEncoding.v_encStr dtb__25) ((Base_dEncoding.v_encStr dtb__26) (((v_encIrTy (mc0 - 1)) dtb__27) ((Base_dEncoding.v_encInt dtb__28) (((v_encIr (mc0 - 1)) dtb__29) mc2))))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__30) -> ((Base_dEncoding.v_encTag 20) (((v_encIrs (mc0 - 1)) dtb__30) mc2))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__31, dtb__32, dtb__33, dtb__34, dtb__35) -> ((Base_dEncoding.v_encTag 19) (((v_encIr (mc0 - 1)) dtb__31) ((Base_dEncoding.v_encInt dtb__32) (((v_encAltM (mc0 - 1)) dtb__33) (((v_encAltM (mc0 - 1)) dtb__34) (((v_encAltM (mc0 - 1)) dtb__35) mc2))))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__36, dtb__37, dtb__38, dtb__39) -> ((Base_dEncoding.v_encTag 18) (((v_encIrTyM (mc0 - 1)) dtb__36) (((v_encIrTyM (mc0 - 1)) dtb__37) (((v_encIr (mc0 - 1)) dtb__38) (((v_encAlts (mc0 - 1)) dtb__39) mc2)))))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__40, dtb__41, dtb__42) -> ((Base_dEncoding.v_encTag 17) (((v_encIr (mc0 - 1)) dtb__40) (((v_encIr (mc0 - 1)) dtb__41) (((v_encIr (mc0 - 1)) dtb__42) mc2))))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__43) -> ((Base_dEncoding.v_encTag 16) (((v_encIr (mc0 - 1)) dtb__43) mc2))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__44, dtb__45, dtb__46) -> ((Base_dEncoding.v_encTag 15) (((v_encAppTy (mc0 - 1)) dtb__44) (((v_encIr (mc0 - 1)) dtb__45) (((v_encIr (mc0 - 1)) dtb__46) mc2))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__47, dtb__48, dtb__49) -> ((Base_dEncoding.v_encTag 14) (((v_encBinders (mc0 - 1)) dtb__47) (((v_encIrTyM (mc0 - 1)) dtb__48) (((v_encIr (mc0 - 1)) dtb__49) mc2))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__50, dtb__51, dtb__52) -> ((Base_dEncoding.v_encTag 13) (((v_encBinders (mc0 - 1)) dtb__50) (((v_encIr (mc0 - 1)) dtb__51) (((v_encIr (mc0 - 1)) dtb__52) mc2))))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__53) -> ((Base_dEncoding.v_encTag 12) ((Base_dEncoding.v_encStr dtb__53) mc2))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__54) -> ((Base_dEncoding.v_encTag 11) ((Base_dEncoding.v_encBool dtb__54) mc2))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__55) -> ((Base_dEncoding.v_encTag 10) ((Base_dEncoding.v_encStr dtb__55) mc2))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__56) -> ((Base_dEncoding.v_encTag 9) ((Base_dEncoding.v_encInt dtb__56) mc2))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__57, dtb__58, dtb__59) -> ((Base_dEncoding.v_encTag 8) (((v_encIrTyM (mc0 - 1)) dtb__57) (((v_encIrTyM (mc0 - 1)) dtb__58) (((v_encIr (mc0 - 1)) dtb__59) mc2))))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__60, dtb__61) -> ((Base_dEncoding.v_encTag 7) ((Base_dEncoding.v_encStr (Vuna_dIr_dSym.v_irRtSymText dtb__60)) (((v_encIrs (mc0 - 1)) dtb__61) mc2)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__62) -> ((Base_dEncoding.v_encTag 6) ((Base_dEncoding.v_encStr (Vuna_dIr_dSym.v_irRtSymText dtb__62)) mc2))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__63, dtb__64, dtb__65, dtb__66) -> ((Base_dEncoding.v_encTag 5) (((v_encIr (mc0 - 1)) dtb__63) ((Base_dEncoding.v_encStr dtb__64) (((v_encFields (mc0 - 1)) dtb__65) (((v_encIrTyM (mc0 - 1)) dtb__66) mc2)))))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__67, dtb__68, dtb__69, dtb__70) -> ((Base_dEncoding.v_encTag 4) (((v_encIr (mc0 - 1)) dtb__67) ((Base_dEncoding.v_encStr dtb__68) ((Base_dEncoding.v_encStr dtb__69) (((v_encIrTyM (mc0 - 1)) dtb__70) mc2)))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__71, dtb__72, dtb__73, dtb__74) -> ((Base_dEncoding.v_encTag 2) ((Base_dEncoding.v_encStr dtb__71) ((Base_dEncoding.v_encStr dtb__72) (((Base_dEncoding.v_encMaybe (v_encIrTys (mc0 - 1))) dtb__73) (((v_encIrs (mc0 - 1)) dtb__74) mc2)))))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__75) -> ((Base_dEncoding.v_encTag 1) ((Base_dEncoding.v_encStr dtb__75) mc2))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__76) -> ((Base_dEncoding.v_encTag 0) (((v_encBinder (mc0 - 1)) dtb__76) mc2))
  | _ -> failwith "DT: impossible branch"
))
# 395 "Vuna/Ir/Codec.vuna"
and v_encIrs = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", (((v_encIrsGo fuel) xs) acc))))))))
# 398 "Vuna/Ir/Codec.vuna"
and v_encIrsGo = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match xs with
  | B_dData_dList.C_List_Nil -> acc
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (((v_encIr (fuel - 1)) dtb__77) (((v_encIrsGo (fuel - 1)) dtb__78) acc))
  | _ -> failwith "DT: impossible branch"
)))

# 445 "Vuna/Ir/Codec.vuna"
let v_decIrVar = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decBinder fuel) c)) (fun (b : Vuna_dIr_dModel.t_IrBinder) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrVar (b)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 448 "Vuna/Ir/Codec.vuna"
let v_decIrGlobal = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (s : string) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrGlobal (s)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 475 "Vuna/Ir/Codec.vuna"
let v_decIrProj3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (base : Vuna_dIr_dModel.t_Ir) (fam : string) (field : string) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (resTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj (base, fam, field, resTy)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 471 "Vuna/Ir/Codec.vuna"
let v_decIrProj2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (base : Vuna_dIr_dModel.t_Ir) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (field : string) (c1 : Base_dEncoding.t_Cur) -> (((((v_decIrProj3 fuel) c1) base) fam) field))))

# 468 "Vuna/Ir/Codec.vuna"
let v_decIrProj1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (base : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrProj2 fuel) c1) base) fam))))

# 489 "Vuna/Ir/Codec.vuna"
let v_decIrRecUpd3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (base : Vuna_dIr_dModel.t_Ir) (fam : string) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (resTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd (base, fam, fields, resTy)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 497 "Vuna/Ir/Codec.vuna"
let v_decIrRt1 = (fun (c : Base_dEncoding.t_Cur) (text : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText text) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRt (dtb__79)); B_dData_dTuple.f_Tuple2_t2_u1 = c }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vuna/Ir/Codec.vuna"
let v_decIrRt = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (text : string) (c1 : Base_dEncoding.t_Cur) -> ((v_decIrRt1 c1) text))))

# 522 "Vuna/Ir/Codec.vuna"
let v_decIrInt = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (n)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 525 "Vuna/Ir/Codec.vuna"
let v_decIrStr = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (s : string) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrStr (s)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 528 "Vuna/Ir/Codec.vuna"
let v_decIrBool = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (b : bool) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrBool (b)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 531 "Vuna/Ir/Codec.vuna"
let v_decIrFloat = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (s : string) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrFloatLit (s)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 251 "Vuna/Ir/Codec.vuna"
let rec v_decAlt = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe ((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) Base_dEncoding.v_decStr)) fuel) c)) (fun (ctor : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (((v_decAlt1 fuel) c1) ctor))))
# 255 "Vuna/Ir/Codec.vuna"
and v_decAlt1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (ctor : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decBinders fuel) c)) (fun (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> ((((v_decAlt2 fuel) c1) ctor) bs))))
# 258 "Vuna/Ir/Codec.vuna"
and v_decAlt2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (ctor : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (body : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = ctor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = bs; Vuna_dIr_dModel.f_IrAlt_irAltBody = body }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 273 "Vuna/Ir/Codec.vuna"
and v_decAlts = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Base_dEncoding.v_curChar c) = 91) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decListHead (fuel - 1)) c)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decAltsGo n) (fuel - 1)) c1) B_dData_dList.C_List_Nil))) else B_dData_dMaybe.C_Maybe_Nothing)))
# 282 "Vuna/Ir/Codec.vuna"
and v_decAltsGo = (fun (n : int) (fuel : int) (c : Base_dEncoding.t_Cur) (acc : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = c })) else (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((v_decAlt fuel) c)) (fun (x : Vuna_dIr_dModel.t_IrAlt) (c1 : Base_dEncoding.t_Cur) -> ((((v_decAltsGo (n - 1)) (fuel - 1)) c1) (B_dData_dList.C_List__x58__x58_ (x, acc))))))))
# 300 "Vuna/Ir/Codec.vuna"
and v_decAltM = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Base_dEncoding.v_curChar c) = 48) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (Base_dEncoding.v_curSkip c) })) else (if ((Base_dEncoding.v_curChar c) = 49) then ((Base_dEncoding.v_thenPair ((v_decAlt (fuel - 1)) (Base_dEncoding.v_curSkip c))) (fun (a : Vuna_dIr_dModel.t_IrAlt) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (a)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))) else B_dData_dMaybe.C_Maybe_Nothing))))
# 325 "Vuna/Ir/Codec.vuna"
and v_decFields = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Base_dEncoding.v_curChar c) = 91) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decListHead (fuel - 1)) c)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decFieldsGo n) (fuel - 1)) c1) B_dData_dList.C_List_Nil))) else B_dData_dMaybe.C_Maybe_Nothing)))
# 334 "Vuna/Ir/Codec.vuna"
and v_decFieldsGo = (fun (n : int) (fuel : int) (c : Base_dEncoding.t_Cur) (acc : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = c })) else (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((v_decField fuel) c)) (fun (x : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) (c1 : Base_dEncoding.t_Cur) -> ((((v_decFieldsGo (n - 1)) (fuel - 1)) c1) (B_dData_dList.C_List__x58__x58_ (x, acc))))))))
# 343 "Vuna/Ir/Codec.vuna"
and v_decField = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (k : string) (c1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c1)) (fun (v : Vuna_dIr_dModel.t_Ir) (c2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = k; B_dData_dTuple.f_Tuple2_t2_u1 = v }; B_dData_dTuple.f_Tuple2_t2_u1 = c2 })))))))
# 414 "Vuna/Ir/Codec.vuna"
and v_decIr = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrTag tag) (fuel - 1)) c1)))))
# 421 "Vuna/Ir/Codec.vuna"
and v_decIrTag = (fun (mc0 : int) (mc1 : int) (mc2 : Base_dEncoding.t_Cur) -> (if (mc0 = 0) then ((v_decIrVar mc1) mc2) else (if (mc0 = 1) then ((v_decIrGlobal mc1) mc2) else (if (mc0 = 2) then ((v_decIrCtor mc1) mc2) else (if (mc0 = 4) then ((v_decIrProj mc1) mc2) else (if (mc0 = 5) then ((v_decIrRecUpd mc1) mc2) else (if (mc0 = 6) then ((v_decIrRt mc1) mc2) else (if (mc0 = 7) then ((v_decIrRtApp mc1) mc2) else (if (mc0 = 8) then ((v_decIrCast mc1) mc2) else (if (mc0 = 9) then ((v_decIrInt mc1) mc2) else (if (mc0 = 10) then ((v_decIrStr mc1) mc2) else (if (mc0 = 11) then ((v_decIrBool mc1) mc2) else (if (mc0 = 12) then ((v_decIrFloat mc1) mc2) else (if (mc0 = 13) then ((v_decIrLet mc1) mc2) else (if (mc0 = 14) then ((v_decIrLam mc1) mc2) else (if (mc0 = 15) then ((v_decIrApp mc1) mc2) else (if (mc0 = 16) then ((v_decIrTail mc1) mc2) else (if (mc0 = 17) then ((v_decIrIf mc1) mc2) else (if (mc0 = 18) then ((v_decIrCase mc1) mc2) else (if (mc0 = 19) then ((v_decIrNatCase mc1) mc2) else (if (mc0 = 20) then ((v_decIrConcat mc1) mc2) else (if (mc0 = 21) then ((v_decIrEffThunk mc1) mc2) else B_dData_dMaybe.C_Maybe_Nothing))))))))))))))))))))))
# 451 "Vuna/Ir/Codec.vuna"
and v_decIrCtor = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrCtor1 fuel) c1) fam))))
# 454 "Vuna/Ir/Codec.vuna"
and v_decIrCtor1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (ctor : string) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrCtor2 fuel) c1) fam) ctor))))
# 457 "Vuna/Ir/Codec.vuna"
and v_decIrCtor2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (ctor : string) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe v_decIrTys) fuel) c)) (fun (tys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (((((v_decIrCtor3 fuel) c1) fam) ctor) tys))))
# 461 "Vuna/Ir/Codec.vuna"
and v_decIrCtor3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (ctor : string) (tys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIrs fuel) c)) (fun (args : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, tys, args)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 465 "Vuna/Ir/Codec.vuna"
and v_decIrProj = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (base : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrProj1 fuel) c1) base))))
# 479 "Vuna/Ir/Codec.vuna"
and v_decIrRecUpd = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (base : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrRecUpd1 fuel) c1) base))))
# 482 "Vuna/Ir/Codec.vuna"
and v_decIrRecUpd1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (base : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrRecUpd2 fuel) c1) base) fam))))
# 485 "Vuna/Ir/Codec.vuna"
and v_decIrRecUpd2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (base : Vuna_dIr_dModel.t_Ir) (fam : string) -> ((Base_dEncoding.v_thenPair ((v_decFields fuel) c)) (fun (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((((v_decIrRecUpd3 fuel) c1) base) fam) fields))))
# 503 "Vuna/Ir/Codec.vuna"
and v_decIrRtApp = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (text : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrRtApp1 fuel) c1) text))))
# 506 "Vuna/Ir/Codec.vuna"
and v_decIrRtApp1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (text : string) -> (match (Vuna_dIr_dSym.v_irRtSymOfText text) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> ((Base_dEncoding.v_thenPair ((v_decIrs fuel) c)) (fun (args : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__80, args)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 512 "Vuna/Ir/Codec.vuna"
and v_decIrCast = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (from : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrCast1 fuel) c1) from))))
# 515 "Vuna/Ir/Codec.vuna"
and v_decIrCast1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (from : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (to_ : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrCast2 fuel) c1) from) to_))))
# 518 "Vuna/Ir/Codec.vuna"
and v_decIrCast2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (from : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (to_ : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (inner : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (from, to_, inner)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 534 "Vuna/Ir/Codec.vuna"
and v_decIrLet = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decBinders fuel) c)) (fun (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrLet1 fuel) c1) bs))))
# 537 "Vuna/Ir/Codec.vuna"
and v_decIrLet1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (scrut : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrLet2 fuel) c1) bs) scrut))))
# 540 "Vuna/Ir/Codec.vuna"
and v_decIrLet2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (body : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (bs, scrut, body)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 543 "Vuna/Ir/Codec.vuna"
and v_decIrLam = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decBinders fuel) c)) (fun (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrLam1 fuel) c1) bs))))
# 546 "Vuna/Ir/Codec.vuna"
and v_decIrLam1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (bodyTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrLam2 fuel) c1) bs) bodyTy))))
# 549 "Vuna/Ir/Codec.vuna"
and v_decIrLam2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (bodyTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (body : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (bs, bodyTy, body)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 553 "Vuna/Ir/Codec.vuna"
and v_decIrApp = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe ((Base_dEncoding.v_decPair v_decIrTy) v_decIrTy)) fuel) c)) (fun (appTy : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrApp1 fuel) c1) appTy))))
# 557 "Vuna/Ir/Codec.vuna"
and v_decIrApp1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (appTy : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (f : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrApp2 fuel) c1) appTy) f))))
# 560 "Vuna/Ir/Codec.vuna"
and v_decIrApp2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (appTy : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (f : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (a : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrApp (appTy, f, a)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 563 "Vuna/Ir/Codec.vuna"
and v_decIrTail = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (inner : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail (inner)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 566 "Vuna/Ir/Codec.vuna"
and v_decIrIf = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (cond : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrIf1 fuel) c1) cond))))
# 569 "Vuna/Ir/Codec.vuna"
and v_decIrIf1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (cond : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (th : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrIf2 fuel) c1) cond) th))))
# 572 "Vuna/Ir/Codec.vuna"
and v_decIrIf2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (cond : Vuna_dIr_dModel.t_Ir) (th : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (el : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf (cond, th, el)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 575 "Vuna/Ir/Codec.vuna"
and v_decIrCase = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (scrutTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrCase1 fuel) c1) scrutTy))))
# 578 "Vuna/Ir/Codec.vuna"
and v_decIrCase1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrutTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (resTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrCase2 fuel) c1) scrutTy) resTy))))
# 582 "Vuna/Ir/Codec.vuna"
and v_decIrCase2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrutTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (resTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (scrut : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((((v_decIrCase3 fuel) c1) scrutTy) resTy) scrut))))
# 586 "Vuna/Ir/Codec.vuna"
and v_decIrCase3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrutTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (resTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((v_decAlts fuel) c)) (fun (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (scrutTy, resTy, scrut, alts)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 590 "Vuna/Ir/Codec.vuna"
and v_decIrNatCase = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (scrut : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrNatCase1 fuel) c1) scrut))))
# 593 "Vuna/Ir/Codec.vuna"
and v_decIrNatCase1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrut : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (fresh : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrNatCase2 fuel) c1) scrut) fresh))))
# 597 "Vuna/Ir/Codec.vuna"
and v_decIrNatCase2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrut : Vuna_dIr_dModel.t_Ir) (fresh : int) -> ((Base_dEncoding.v_thenPair ((v_decAltM fuel) c)) (fun (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (((((v_decIrNatCase3 fuel) c1) scrut) fresh) zero))))
# 601 "Vuna/Ir/Codec.vuna"
and v_decIrNatCase3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrut : Vuna_dIr_dModel.t_Ir) (fresh : int) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decAltM fuel) c)) (fun (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decIrNatCase4 fuel) c1) scrut) fresh) zero) succ))))
# 605 "Vuna/Ir/Codec.vuna"
and v_decIrNatCase4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (scrut : Vuna_dIr_dModel.t_Ir) (fresh : int) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decAltM fuel) c)) (fun (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase (scrut, fresh, zero, succ, catch)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 609 "Vuna/Ir/Codec.vuna"
and v_decIrConcat = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIrs fuel) c)) (fun (parts : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany (parts)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 612 "Vuna/Ir/Codec.vuna"
and v_decIrEffThunk = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decIrEffThunk1 fuel) c1) fam))))
# 615 "Vuna/Ir/Codec.vuna"
and v_decIrEffThunk1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (ctor : string) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrEffThunk2 fuel) c1) fam) ctor))))
# 619 "Vuna/Ir/Codec.vuna"
and v_decIrEffThunk2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (ctor : string) -> ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (unitTy : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> (((((v_decIrEffThunk3 fuel) c1) fam) ctor) unitTy))))
# 623 "Vuna/Ir/Codec.vuna"
and v_decIrEffThunk3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (ctor : string) (unitTy : Vuna_dIr_dModel.t_IrTy) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (arity : int) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decIrEffThunk4 fuel) c1) fam) ctor) unitTy) arity))))
# 627 "Vuna/Ir/Codec.vuna"
and v_decIrEffThunk4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (ctor : string) (unitTy : Vuna_dIr_dModel.t_IrTy) (arity : int) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (prim : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (fam, ctor, unitTy, arity, prim)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))
# 631 "Vuna/Ir/Codec.vuna"
and v_decIrs = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Base_dEncoding.v_curChar c) = 91) then ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decListHead (fuel - 1)) c)) (fun (n : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrsGo n) (fuel - 1)) c1) B_dData_dList.C_List_Nil))) else B_dData_dMaybe.C_Maybe_Nothing)))
# 640 "Vuna/Ir/Codec.vuna"
and v_decIrsGo = (fun (n : int) (fuel : int) (c : Base_dEncoding.t_Cur) (acc : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = c })) else (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (x : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> ((((v_decIrsGo (n - 1)) (fuel - 1)) c1) (B_dData_dList.C_List__x58__x58_ (x, acc))))))))

# 652 "Vuna/Ir/Codec.vuna"
let v_encTyDecl = (fun (fuel : int) (decl : Vuna_dIr_dModel.t_IrTyDecl) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match decl with
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__81, dtb__82, dtb__83) -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__81) ((Base_dEncoding.v_encInt dtb__82) (((Base_dEncoding.v_encList ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) (v_encIrTys (fuel - 1)))) dtb__83) acc))))
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__84, dtb__85, dtb__86, dtb__87) -> ((Base_dEncoding.v_encTag 1) ((Base_dEncoding.v_encStr dtb__84) ((Base_dEncoding.v_encInt dtb__85) (((Base_dEncoding.v_encList ((Base_dEncoding.v_encPair Base_dEncoding.v_encInt) Base_dEncoding.v_encStr)) dtb__86) (((v_encIrTys (fuel - 1)) dtb__87) acc)))))
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__88, dtb__89, dtb__90) -> ((Base_dEncoding.v_encTag 2) ((Base_dEncoding.v_encStr dtb__88) ((Base_dEncoding.v_encInt dtb__89) (((v_encIrTy (fuel - 1)) dtb__90) acc))))
  | _ -> failwith "DT: impossible branch"
)))

# 682 "Vuna/Ir/Codec.vuna"
let v_decTyDeclVariant2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (arity : int) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList ((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) v_decIrTys)) fuel) c)) (fun (ctors : (string, Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (fam, arity, ctors)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 678 "Vuna/Ir/Codec.vuna"
let v_decTyDeclVariant1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (arity : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decTyDeclVariant2 fuel) c1) fam) arity))))

# 675 "Vuna/Ir/Codec.vuna"
let v_decTyDeclVariant = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decTyDeclVariant1 fuel) c1) fam))))

# 701 "Vuna/Ir/Codec.vuna"
let v_decTyDeclRecord3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (arity : int) (order : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decIrTys fuel) c)) (fun (tys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (fam, arity, order, tys)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 695 "Vuna/Ir/Codec.vuna"
let v_decTyDeclRecord2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (arity : int) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList ((Base_dEncoding.v_decPair Base_dEncoding.v_decInt) Base_dEncoding.v_decStr)) fuel) c)) (fun (order : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((((v_decTyDeclRecord3 fuel) c1) fam) arity) order))))

# 691 "Vuna/Ir/Codec.vuna"
let v_decTyDeclRecord1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (arity : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decTyDeclRecord2 fuel) c1) fam) arity))))

# 688 "Vuna/Ir/Codec.vuna"
let v_decTyDeclRecord = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decTyDeclRecord1 fuel) c1) fam))))

# 712 "Vuna/Ir/Codec.vuna"
let v_decTyDeclUnboxed2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (arity : int) -> ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (ty : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (fam, arity, ty)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 708 "Vuna/Ir/Codec.vuna"
let v_decTyDeclUnboxed1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (arity : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decTyDeclUnboxed2 fuel) c1) fam) arity))))

# 705 "Vuna/Ir/Codec.vuna"
let v_decTyDeclUnboxed = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decTyDeclUnboxed1 fuel) c1) fam))))

# 669 "Vuna/Ir/Codec.vuna"
let v_decTyDeclTag = (fun (mc0 : int) (mc1 : int) (mc2 : Base_dEncoding.t_Cur) -> (if (mc0 = 0) then ((v_decTyDeclVariant mc1) mc2) else (if (mc0 = 1) then ((v_decTyDeclRecord mc1) mc2) else (if (mc0 = 2) then ((v_decTyDeclUnboxed mc1) mc2) else B_dData_dMaybe.C_Maybe_Nothing))))

# 662 "Vuna/Ir/Codec.vuna"
let v_decTyDecl = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (c1 : Base_dEncoding.t_Cur) -> (((v_decTyDeclTag tag) (fuel - 1)) c1)))))

# 719 "Vuna/Ir/Codec.vuna"
let v_encDef = (fun (fuel : int) (decl : Vuna_dIr_dModel.t_IrDef) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (match decl with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96, dtb__97, dtb__98) -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__91) ((Base_dEncoding.v_encInt dtb__92) ((v_encStrs dtb__93) (((v_encIrTyM (fuel - 1)) dtb__94) (((v_encIr (fuel - 1)) dtb__95) ((Base_dEncoding.v_encBool dtb__96) ((Base_dEncoding.v_encBool dtb__97) ((v_encSpanM dtb__98) acc)))))))))
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__99, dtb__100, dtb__101, dtb__102) -> ((Base_dEncoding.v_encTag 1) ((Base_dEncoding.v_encStr dtb__99) (((v_encIrTy (fuel - 1)) dtb__100) ((Base_dEncoding.v_encStr dtb__101) ((v_encSpanM dtb__102) acc)))))
  | _ -> failwith "DT: impossible branch"
)))

# 768 "Vuna/Ir/Codec.vuna"
let v_decDefRec7 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (arity : int) (deps : string B_dData_dList.t_List) (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (body : Vuna_dIr_dModel.t_Ir) (recOk : bool) (initGuard : bool) -> ((Base_dEncoding.v_thenPair ((v_decSpanM fuel) c)) (fun (span : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (name, arity, deps, ty, body, recOk, initGuard, span)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 762 "Vuna/Ir/Codec.vuna"
let v_decDefRec6 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (arity : int) (deps : string B_dData_dList.t_List) (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (body : Vuna_dIr_dModel.t_Ir) (recOk : bool) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (initGuard : bool) (c1 : Base_dEncoding.t_Cur) -> (((((((((v_decDefRec7 fuel) c1) name) arity) deps) ty) body) recOk) initGuard))))

# 758 "Vuna/Ir/Codec.vuna"
let v_decDefRec5 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (arity : int) (deps : string B_dData_dList.t_List) (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (body : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (recOk : bool) (c1 : Base_dEncoding.t_Cur) -> ((((((((v_decDefRec6 fuel) c1) name) arity) deps) ty) body) recOk))))

# 754 "Vuna/Ir/Codec.vuna"
let v_decDefRec4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (arity : int) (deps : string B_dData_dList.t_List) (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (body : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((((((v_decDefRec5 fuel) c1) name) arity) deps) ty) body))))

# 750 "Vuna/Ir/Codec.vuna"
let v_decDefRec3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (arity : int) (deps : string B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decIrTyM fuel) c)) (fun (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decDefRec4 fuel) c1) name) arity) deps) ty))))

# 746 "Vuna/Ir/Codec.vuna"
let v_decDefRec2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (arity : int) -> ((Base_dEncoding.v_thenPair ((v_decStrs fuel) c)) (fun (deps : string B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((((v_decDefRec3 fuel) c1) name) arity) deps))))

# 743 "Vuna/Ir/Codec.vuna"
let v_decDefRec1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt fuel) c)) (fun (arity : int) (c1 : Base_dEncoding.t_Cur) -> ((((v_decDefRec2 fuel) c1) name) arity))))

# 740 "Vuna/Ir/Codec.vuna"
let v_decDefRec = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (name : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decDefRec1 fuel) c1) name))))

# 784 "Vuna/Ir/Codec.vuna"
let v_decDefExtern3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (ty : Vuna_dIr_dModel.t_IrTy) (cName : string) -> ((Base_dEncoding.v_thenPair ((v_decSpanM fuel) c)) (fun (span : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrExternDef (name, ty, cName, span)); B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 780 "Vuna/Ir/Codec.vuna"
let v_decDefExtern2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) (ty : Vuna_dIr_dModel.t_IrTy) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (cName : string) (c1 : Base_dEncoding.t_Cur) -> (((((v_decDefExtern3 fuel) c1) name) ty) cName))))

# 777 "Vuna/Ir/Codec.vuna"
let v_decDefExtern1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (name : string) -> ((Base_dEncoding.v_thenPair ((v_decIrTy fuel) c)) (fun (ty : Vuna_dIr_dModel.t_IrTy) (c1 : Base_dEncoding.t_Cur) -> ((((v_decDefExtern2 fuel) c1) name) ty))))

# 774 "Vuna/Ir/Codec.vuna"
let v_decDefExtern = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (name : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decDefExtern1 fuel) c1) name))))

# 735 "Vuna/Ir/Codec.vuna"
let v_decDefTag = (fun (mc0 : int) (mc1 : int) (mc2 : Base_dEncoding.t_Cur) -> (if (mc0 = 0) then ((v_decDefRec mc1) mc2) else (if (mc0 = 1) then ((v_decDefExtern mc1) mc2) else B_dData_dMaybe.C_Maybe_Nothing)))

# 728 "Vuna/Ir/Codec.vuna"
let v_decDef = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (c1 : Base_dEncoding.t_Cur) -> (((v_decDefTag tag) (fuel - 1)) c1)))))

# 788 "Vuna/Ir/Codec.vuna"
let v_encGroup = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrGroup) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = dtb__103; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = dtb__104 } -> ((Base_dEncoding.v_encBool dtb__103) (((Base_dEncoding.v_encList (v_encDef (mc0 - 1))) dtb__104) mc2))
  | _ -> failwith "DT: impossible branch"
))

# 794 "Vuna/Ir/Codec.vuna"
let v_decGroup1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (isRec : bool) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decDef) fuel) c)) (fun (defs : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = isRec; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = defs }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 791 "Vuna/Ir/Codec.vuna"
let v_decGroup = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (isRec : bool) (c1 : Base_dEncoding.t_Cur) -> (((v_decGroup1 fuel) c1) isRec))))

# 801 "Vuna/Ir/Codec.vuna"
let v_encEntry = (fun (fuel : int) (e : Vuna_dIr_dModel.t_IrEntry) (acc : string B_dData_dList.t_List) -> (((v_encIr (fuel - 1)) (e).Vuna_dIr_dModel.f_IrEntry_irEntryShow) ((Base_dEncoding.v_encStr (e).Vuna_dIr_dModel.f_IrEntry_irEntryMain) ((Base_dEncoding.v_encBool (e).Vuna_dIr_dModel.f_IrEntry_irEntryIsAction) (((Base_dEncoding.v_encMaybe Base_dEncoding.v_encStr) (e).Vuna_dIr_dModel.f_IrEntry_irEntryRunMain) ((v_encStrs (e).Vuna_dIr_dModel.f_IrEntry_irEntryHandlers) ((v_encStrs (e).Vuna_dIr_dModel.f_IrEntry_irEntryRowTags) acc)))))))

# 830 "Vuna/Ir/Codec.vuna"
let v_decEntry5 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (show : Vuna_dIr_dModel.t_Ir) (main : string) (isAction : bool) (runMain : string B_dData_dMaybe.t_Maybe) (handlers : string B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decStrs fuel) c)) (fun (rowTags : string B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrEntry_irEntryShow = show; Vuna_dIr_dModel.f_IrEntry_irEntryMain = main; Vuna_dIr_dModel.f_IrEntry_irEntryIsAction = isAction; Vuna_dIr_dModel.f_IrEntry_irEntryRunMain = runMain; Vuna_dIr_dModel.f_IrEntry_irEntryHandlers = handlers; Vuna_dIr_dModel.f_IrEntry_irEntryRowTags = rowTags }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 824 "Vuna/Ir/Codec.vuna"
let v_decEntry4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (show : Vuna_dIr_dModel.t_Ir) (main : string) (isAction : bool) (runMain : string B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((v_decStrs fuel) c)) (fun (handlers : string B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((((((v_decEntry5 fuel) c1) show) main) isAction) runMain) handlers))))

# 818 "Vuna/Ir/Codec.vuna"
let v_decEntry3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (show : Vuna_dIr_dModel.t_Ir) (main : string) (isAction : bool) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe Base_dEncoding.v_decStr) fuel) c)) (fun (runMain : string B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decEntry4 fuel) c1) show) main) isAction) runMain))))

# 814 "Vuna/Ir/Codec.vuna"
let v_decEntry2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (show : Vuna_dIr_dModel.t_Ir) (main : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (isAction : bool) (c1 : Base_dEncoding.t_Cur) -> (((((v_decEntry3 fuel) c1) show) main) isAction))))

# 811 "Vuna/Ir/Codec.vuna"
let v_decEntry1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (show : Vuna_dIr_dModel.t_Ir) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (main : string) (c1 : Base_dEncoding.t_Cur) -> ((((v_decEntry2 fuel) c1) show) main))))

# 808 "Vuna/Ir/Codec.vuna"
let v_decEntry = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decIr fuel) c)) (fun (show : Vuna_dIr_dModel.t_Ir) (c1 : Base_dEncoding.t_Cur) -> (((v_decEntry1 fuel) c1) show))))

# 839 "Vuna/Ir/Codec.vuna"
let v_encListFam = (fun (mc0 : Vuna_dIr_dModel.t_IrListFam) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Vuna_dIr_dModel.f_IrListFam_irListFamily = dtb__105; Vuna_dIr_dModel.f_IrListFam_irListNil = dtb__106; Vuna_dIr_dModel.f_IrListFam_irListCons = dtb__107 } -> ((Base_dEncoding.v_encStr dtb__105) ((Base_dEncoding.v_encStr dtb__106) ((Base_dEncoding.v_encStr dtb__107) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 848 "Vuna/Ir/Codec.vuna"
let v_decListFam2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) (nil : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (cons : string) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrListFam_irListFamily = fam; Vuna_dIr_dModel.f_IrListFam_irListNil = nil; Vuna_dIr_dModel.f_IrListFam_irListCons = cons }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 845 "Vuna/Ir/Codec.vuna"
let v_decListFam1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (fam : string) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (nil : string) (c1 : Base_dEncoding.t_Cur) -> ((((v_decListFam2 fuel) c1) fam) nil))))

# 842 "Vuna/Ir/Codec.vuna"
let v_decListFam = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr fuel) c)) (fun (fam : string) (c1 : Base_dEncoding.t_Cur) -> (((v_decListFam1 fuel) c1) fam))))

# 853 "Vuna/Ir/Codec.vuna"
let v_decNamedInt = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decList (fun (f : int) (c2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) ((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) Base_dEncoding.v_decInt)) f) c2)) (fun (p : (string, (string, int) B_dData_dTuple.t_Tuple2) B_dData_dTuple.t_Tuple2) (c3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_secondOf p)); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_secondOf p)) }; B_dData_dTuple.f_Tuple2_t2_u1 = c3 })))))) fuel) c))

# 861 "Vuna/Ir/Codec.vuna"
let v_decCtorShapes = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (((Base_dEncoding.v_decList (fun (f : int) (c2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) ((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) v_decBools)) f) c2)) (fun (p : (string, (string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) B_dData_dTuple.t_Tuple2) (c3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_secondOf p)); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_secondOf p)) }; B_dData_dTuple.f_Tuple2_t2_u1 = c3 })))))) fuel) c))

# 869 "Vuna/Ir/Codec.vuna"
let v_encNamedInt = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__108; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__109; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__110 } -> ((((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) Base_dEncoding.v_encInt)) { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 } }) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 872 "Vuna/Ir/Codec.vuna"
let v_encCtorShape = (fun (mc0 : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__111; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__112; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__113 } -> ((((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) v_encBools)) { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__111; B_dData_dTuple.f_Tuple2_t2_u1 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 } }) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 876 "Vuna/Ir/Codec.vuna"
let v_encShared = (fun (s : Vuna_dIr_dModel.t_IrShared) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encList ((Base_dEncoding.v_encPair Base_dEncoding.v_encStr) (Base_dEncoding.v_encList ((Base_dEncoding.v_encPair Base_dEncoding.v_encInt) Base_dEncoding.v_encStr)))) (s).Vuna_dIr_dModel.f_IrShared_irSharedRecordFields) (((Base_dEncoding.v_encMaybe v_encListFam) (s).Vuna_dIr_dModel.f_IrShared_irSharedListFam) ((Base_dEncoding.v_encBool (s).Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat) ((Base_dEncoding.v_encBool (s).Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace) ((Base_dEncoding.v_encBool (s).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs) (((Base_dEncoding.v_encList v_encNamedInt) (s).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) (((Base_dEncoding.v_encList v_encCtorShape) (s).Vuna_dIr_dModel.f_IrShared_irSharedCtorShapes) ((Base_dEncoding.v_encBool (s).Vuna_dIr_dModel.f_IrShared_irSharedUsesHost) ((Base_dEncoding.v_encBool (s).Vuna_dIr_dModel.f_IrShared_irSharedUsesEff) ((Base_dEncoding.v_encBool (s).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat) acc)))))))))))

# 934 "Vuna/Ir/Codec.vuna"
let v_decShared9 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) (usesTrace : bool) (usesObs : bool) (defLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (ctorShapes : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (usesHost : bool) (usesEff : bool) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (vecFlat : bool) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrShared_irSharedRecordFields = recFields; Vuna_dIr_dModel.f_IrShared_irSharedListFam = listFam; Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat = usesFloat; Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace = usesTrace; Vuna_dIr_dModel.f_IrShared_irSharedUsesObs = usesObs; Vuna_dIr_dModel.f_IrShared_irSharedDefLocs = defLocs; Vuna_dIr_dModel.f_IrShared_irSharedCtorShapes = ctorShapes; Vuna_dIr_dModel.f_IrShared_irSharedUsesHost = usesHost; Vuna_dIr_dModel.f_IrShared_irSharedUsesEff = usesEff; Vuna_dIr_dModel.f_IrShared_irSharedVecFlat = vecFlat }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 927 "Vuna/Ir/Codec.vuna"
let v_decShared8 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) (usesTrace : bool) (usesObs : bool) (defLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (ctorShapes : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (usesHost : bool) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (usesEff : bool) (c1 : Base_dEncoding.t_Cur) -> (((((((((((v_decShared9 fuel) c1) recFields) listFam) usesFloat) usesTrace) usesObs) defLocs) ctorShapes) usesHost) usesEff))))

# 921 "Vuna/Ir/Codec.vuna"
let v_decShared7 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) (usesTrace : bool) (usesObs : bool) (defLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (ctorShapes : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (usesHost : bool) (c1 : Base_dEncoding.t_Cur) -> ((((((((((v_decShared8 fuel) c1) recFields) listFam) usesFloat) usesTrace) usesObs) defLocs) ctorShapes) usesHost))))

# 915 "Vuna/Ir/Codec.vuna"
let v_decShared6 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) (usesTrace : bool) (usesObs : bool) (defLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((v_decCtorShapes fuel) c)) (fun (ctorShapes : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((((((((v_decShared7 fuel) c1) recFields) listFam) usesFloat) usesTrace) usesObs) defLocs) ctorShapes))))

# 909 "Vuna/Ir/Codec.vuna"
let v_decShared5 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) (usesTrace : bool) (usesObs : bool) -> ((Base_dEncoding.v_thenPair ((v_decNamedInt fuel) c)) (fun (defLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> ((((((((v_decShared6 fuel) c1) recFields) listFam) usesFloat) usesTrace) usesObs) defLocs))))

# 903 "Vuna/Ir/Codec.vuna"
let v_decShared4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) (usesTrace : bool) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (usesObs : bool) (c1 : Base_dEncoding.t_Cur) -> (((((((v_decShared5 fuel) c1) recFields) listFam) usesFloat) usesTrace) usesObs))))

# 897 "Vuna/Ir/Codec.vuna"
let v_decShared3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (usesFloat : bool) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (usesTrace : bool) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decShared4 fuel) c1) recFields) listFam) usesFloat) usesTrace))))

# 893 "Vuna/Ir/Codec.vuna"
let v_decShared2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (usesFloat : bool) (c1 : Base_dEncoding.t_Cur) -> (((((v_decShared3 fuel) c1) recFields) listFam) usesFloat))))

# 889 "Vuna/Ir/Codec.vuna"
let v_decShared1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe v_decListFam) fuel) c)) (fun (listFam : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> ((((v_decShared2 fuel) c1) recFields) listFam))))

# 883 "Vuna/Ir/Codec.vuna"
let v_decShared = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList ((Base_dEncoding.v_decPair Base_dEncoding.v_decStr) (Base_dEncoding.v_decList ((Base_dEncoding.v_decPair Base_dEncoding.v_decInt) Base_dEncoding.v_decStr)))) fuel) c)) (fun (recFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((v_decShared1 fuel) c1) recFields))))

# 943 "Vuna/Ir/Codec.vuna"
let v_encUnit = (fun (fuel : int) (u : Vuna_dIr_dModel.t_IrUnit) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then acc else (((Base_dEncoding.v_encList (v_encTyDecl (fuel - 1))) (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) (((Base_dEncoding.v_encList (v_encGroup (fuel - 1))) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) ((Base_dEncoding.v_encBool (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily) ((v_encStrs (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs) (((Base_dEncoding.v_encMaybe (v_encEntry (fuel - 1))) (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry) acc)))))))

# 972 "Vuna/Ir/Codec.vuna"
let v_decUnit4 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (tyDecls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (groups : Vuna_dIr_dModel.t_IrGroup B_dData_dList.t_List) (hasListFamily : bool) (typeRefs : string B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe v_decEntry) fuel) c)) (fun (entry : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) (c1 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = tyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = groups; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = hasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = typeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = entry }; B_dData_dTuple.f_Tuple2_t2_u1 = c1 })))))

# 966 "Vuna/Ir/Codec.vuna"
let v_decUnit3 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (tyDecls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (groups : Vuna_dIr_dModel.t_IrGroup B_dData_dList.t_List) (hasListFamily : bool) -> ((Base_dEncoding.v_thenPair ((v_decStrs fuel) c)) (fun (typeRefs : string B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> ((((((v_decUnit4 fuel) c1) tyDecls) groups) hasListFamily) typeRefs))))

# 960 "Vuna/Ir/Codec.vuna"
let v_decUnit2 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (tyDecls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (groups : Vuna_dIr_dModel.t_IrGroup B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool fuel) c)) (fun (hasListFamily : bool) (c1 : Base_dEncoding.t_Cur) -> (((((v_decUnit3 fuel) c1) tyDecls) groups) hasListFamily))))

# 956 "Vuna/Ir/Codec.vuna"
let v_decUnit1 = (fun (fuel : int) (c : Base_dEncoding.t_Cur) (tyDecls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decGroup) fuel) c)) (fun (groups : Vuna_dIr_dModel.t_IrGroup B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> ((((v_decUnit2 fuel) c1) tyDecls) groups))))

# 953 "Vuna/Ir/Codec.vuna"
let v_decUnit = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decTyDecl) fuel) c)) (fun (tyDecls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (c1 : Base_dEncoding.t_Cur) -> (((v_decUnit1 fuel) c1) tyDecls))))

# 979 "Vuna/Ir/Codec.vuna"
let v_irEncoderFuel = 16777216

# 983 "Vuna/Ir/Codec.vuna"
let v_encodeProgram = (fun (p : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dEncoding.v_encTop (fun (x : Vuna_dIr_dModel.t_IrProgram) (acc : string B_dData_dList.t_List) -> ((v_encShared (Vuna_dIr_dModel.v_irProgSharedOf x)) (((v_encUnit v_irEncoderFuel) (Vuna_dIr_dModel.v_irProgUnitOf x)) acc)))) p))

# 988 "Vuna/Ir/Codec.vuna"
let v_decodeProgram = (fun (fuel : int) (bytes : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((String.length bytes) <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_thenPair ((v_decShared fuel) (Base_dEncoding.v_curOf bytes))) (fun (shared : Vuna_dIr_dModel.t_IrShared) (c1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decUnit fuel) c1)) (fun (unit : Vuna_dIr_dModel.t_IrUnit) (c2 : Base_dEncoding.t_Cur) -> (if (Base_dEncoding.v_curAtEnd c2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrProgram_irProgShared = shared; Vuna_dIr_dModel.f_IrProgram_irProgUnit = unit }; B_dData_dTuple.f_Tuple2_t2_u1 = c2 })) else B_dData_dMaybe.C_Maybe_Nothing))))) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match dtb__114 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__115))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1000 "Vuna/Ir/Codec.vuna"
let v_encodeUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dEncoding.v_encTop (v_encUnit v_irEncoderFuel)) u))

# 1004 "Vuna/Ir/Codec.vuna"
let v_decodeUnit = (fun (fuel : int) (bytes : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((String.length bytes) <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_thenPair ((v_decUnit fuel) (Base_dEncoding.v_curOf bytes))) (fun (unit : Vuna_dIr_dModel.t_IrUnit) (c2 : Base_dEncoding.t_Cur) -> (if (Base_dEncoding.v_curAtEnd c2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = unit; B_dData_dTuple.f_Tuple2_t2_u1 = c2 })) else B_dData_dMaybe.C_Maybe_Nothing))) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match dtb__117 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__118; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__119 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__118))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
