open Vuna_runtime
type 'a0 t_List = C_List_Nil | C_List__x58__x58_ of ('a0) * ('a0 t_List)
and t_Unit = C_Unit_MkUnit
and t__uVecFlatMarker = |
and 'a0 t_Vec = ('a0 array)
and t_Ordering = C_Ordering_LT | C_Ordering_EQ | C_Ordering_GT
and t_Named = |
and t_Row = C_Row_Nil | C_Row__x58__x58_ of (t_Row)
and t_Member = C_Member_Here | C_Member_There of (t_Member)
and t_EffUnit = C_EffUnit_MkEffUnit
and 'a0 t_Eff = Obj.t
and t_HostOp = |
and t_FieldLabel = |
and 'a0 t_Eq = C_Eq_Eq of (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool)
and 'a0 t_Ord = C_Ord_Ord of (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool)
and 'a0 t_Num = C_Num_Num of (('a0) -> ('a0) -> 'a0) * (('a0) -> ('a0) -> 'a0) * (('a0) -> ('a0) -> 'a0) * (('a0) -> ('a0) -> 'a0)
and 'a0 t_Neg = C_Neg_Neg of (('a0) -> 'a0)
and 'a0 t_Show = C_Show_Show of (('a0) -> string)
and 'a0 t_Functor = C_Functor_Functor of (Obj.t)
and 'a0 t_Applicative = C_Applicative_Applicative of (Obj.t) * (Obj.t) * (Obj.t)
and 'a0 t_Monad = C_Monad_Monad of (Obj.t)
and 'a0 t_Interp = C_Interp_Interp of (('a0) -> string)
and 'a0 t_FromString = C_FromString_FromString of ((string) -> 'a0)
and 'a0 t_FromInt = C_FromInt_FromInt of ((int) -> 'a0)
and 'a0 t_FromFloat = C_FromFloat_FromFloat of ((float) -> 'a0)
and ('a0, 'a1) t_HasField = C_HasField_HasField of (('a0) -> 'a1)


let dtp_unpack (s : string) =
  let rec go i acc = if i < 0 then acc else go (i - 1) (C_List__x58__x58_ (Char.code (String.unsafe_get s i), acc)) in
  go (String.length s - 1) C_List_Nil
let dtp_pack xs =
  let rec len n l = match l with C_List_Nil -> n | C_List__x58__x58_ (_, rest) -> len (n + 1) rest in
  let buf = Bytes.create (len 0 xs) in
  let rec go i l = match l with
    | C_List_Nil -> ()
    | C_List__x58__x58_ (x, rest) -> Bytes.unsafe_set buf i (Char.chr x); go (i + 1) rest
  in
  (go 0 xs; Bytes.unsafe_to_string buf)

let dtp_listOf xs = List.fold_right (fun x acc -> C_List__x58__x58_ (x, acc)) xs C_List_Nil
let dtp_ocamlOf xs =
  let rec go l = match l with C_List_Nil -> [] | C_List__x58__x58_ (x, rest) -> x :: go rest in
  go xs

let dtp_concatMany xs =
  let rec len acc l = match l with C_List_Nil -> acc | C_List__x58__x58_ (x, rest) -> len (acc + String.length x) rest in
  let n = len 0 xs in
  let buf = Bytes.create n in
  let rec put off l = match l with
    | C_List_Nil -> ()
    | C_List__x58__x58_ (x, rest) ->
      let k = String.length x in
      Bytes.blit_string x 0 buf off k;
      put (off + k) rest
  in
  (put 0 xs; Bytes.unsafe_to_string buf)

let dtp_substTemplate tmpl xs =
  let args = Array.of_list (dtp_ocamlOf xs) in
  let n = String.length tmpl and na = Array.length args in
  let rec scan_len i acc =
    if i >= n then acc
    else if tmpl.[i] = '<' then begin
      let j = ref (i + 1) and k = ref 0 in
      while !j < n && tmpl.[!j] >= '0' && tmpl.[!j] <= '9' do
        k := !k * 10 + (Char.code tmpl.[!j] - 48); incr j
      done;
      if !j < n && tmpl.[!j] = '>' && !j > i + 1 then
        if !k < na then scan_len (!j + 1) (acc + String.length args.(!k))
        else scan_len (!j + 1) (acc + (!j - i + 1))
      else scan_len (i + 1) (acc + 1)
    end else scan_len (i + 1) (acc + 1)
  in
  let out = Bytes.create (scan_len 0 0) in
  let rec fill i o =
    if i >= n then o
    else if tmpl.[i] = '<' then begin
      let j = ref (i + 1) and k = ref 0 in
      while !j < n && tmpl.[!j] >= '0' && tmpl.[!j] <= '9' do
        k := !k * 10 + (Char.code tmpl.[!j] - 48); incr j
      done;
      if !j < n && tmpl.[!j] = '>' && !j > i + 1 then
        if !k < na then begin
          let s = args.(!k) in
          Bytes.blit_string s 0 out o (String.length s);
          fill (!j + 1) (o + String.length s)
        end else begin
          let l = !j - i + 1 in
          Bytes.blit_string tmpl i out o l;
          fill (!j + 1) (o + l)
        end
      else (Bytes.set out o '<'; fill (i + 1) (o + 1))
    end else (Bytes.set out o tmpl.[i]; fill (i + 1) (o + 1))
  in
  let m = fill 0 0 in
  Bytes.sub_string out 0 m
# 400 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Bool = (C_Show_Show ((fun mc0 -> (if mc0 then "True" else "False"))))

# 404 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Int = (C_Show_Show ((fun n -> (string_of_int n))))

# 407 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_String = (C_Show_Show ((fun s -> (dt_show_string s))))

# 416 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Unit = (C_Show_Show ((fun mc0 -> (match mc0 with
  | C_Unit_MkUnit -> "MkUnit"
  | _ -> failwith "DT: impossible branch"
))))

# 419 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Ordering = (C_Show_Show ((fun o -> (match o with
  | C_Ordering_LT -> "LT"
  | C_Ordering_EQ -> "EQ"
  | C_Ordering_GT -> "GT"
  | _ -> failwith "DT: impossible branch"
))))

# 426 "@builtin/Core.vuna"
let v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int = (C_Eq_Eq ((fun x y -> (x = y)), (fun x y -> (x <> y))))

# 430 "@builtin/Core.vuna"
let v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Int = (C_Ord_Ord ((fun x y -> (x < y)), (fun x y -> (x <= y)), (fun x y -> (x > y)), (fun x y -> (x >= y))))

# 436 "@builtin/Core.vuna"
let v_Num_u2439e30f660c6628_uCore_x36_46_x36_Int = (C_Num_Num ((fun x y -> (x + y)), (fun x y -> (x - y)), (fun x y -> (x * y)), (fun x y -> (if y = 0 then failwith "division by zero" else x / y))))

# 442 "@builtin/Core.vuna"
let v_Neg_u8fb44ba14d9cc7a5_uCore_x36_46_x36_Int = (C_Neg_Neg ((fun x -> (0 - x))))

# 445 "@builtin/Core.vuna"
let v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Float = (C_Eq_Eq ((fun x y -> (x = y)), (fun x y -> (x <> y))))

# 449 "@builtin/Core.vuna"
let v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Float = (C_Ord_Ord ((fun x y -> (x < y)), (fun x y -> (x <= y)), (fun x y -> (x > y)), (fun x y -> (x >= y))))

# 455 "@builtin/Core.vuna"
let v_Num_u2439e30f660c6628_uCore_x36_46_x36_Float = (C_Num_Num ((fun x y -> (x +. y)), (fun x y -> (x -. y)), (fun x y -> (x *. y)), (fun x y -> (x /. y))))

# 461 "@builtin/Core.vuna"
let v_Neg_u8fb44ba14d9cc7a5_uCore_x36_46_x36_Float = (C_Neg_Neg ((fun x -> (0.0 -. x))))

# 467 "@builtin/Core.vuna"
let v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String = (C_Interp_Interp ((fun s -> s)))

# 470 "@builtin/Core.vuna"
let v_FromString_u0f90348ee77e63fc_uCore_x36_46_x36_String = (C_FromString_FromString ((fun s -> s)))

# 473 "@builtin/Core.vuna"
let v_FromInt_ub6ee5d046efac113_uCore_x36_46_x36_Int = (C_FromInt_FromInt ((fun n -> n)))

# 476 "@builtin/Core.vuna"
let v_FromFloat_ue42b96b6e33e40de_uCore_x36_46_x36_Float = (C_FromFloat_FromFloat ((fun x -> x)))

# 479 "@builtin/Core.vuna"
let v_Functor_u1585bd5821564ec3_uCore_x36_46_x36_Eff_ur = (C_Functor_Functor (((Obj.magic (fun dtb_u_u55 dtb_u_u56 -> (Obj.repr ((fun dtb_u_u57 -> (let dtb_u_u58 = Obj.obj (dtb_u_u56) in (dtb_u_u55 (dtb_u_u58 dtb_u_u57)))))))) : Obj.t)))

# 487 "@builtin/Core.vuna"
let v_Monad_u5e9a06959043f60e_uCore_x36_46_x36_Eff_ur = (C_Monad_Monad (((Obj.magic (fun dtb_u_u62 dtb_u_u63 -> (Obj.repr ((fun dtb_u_u64 -> (let dtb_u_u65 = Obj.obj (dtb_u_u62) in (let dtb_u_u66 = Obj.obj ((dtb_u_u63 (dtb_u_u65 dtb_u_u64))) in (dtb_u_u66 dtb_u_u64)))))))) : Obj.t)))

# 497 "@builtin/Core.vuna"
let v_Applicative_ue2e0552ca939fe75_uCore_x36_46_x36_Eff_ur = (C_Applicative_Applicative (((Obj.magic (fun dtb_u_u69 -> (Obj.repr ((fun dtb_u_u70 -> dtb_u_u69))))) : Obj.t), ((Obj.magic (fun dtb_u_u73 dtb_u_u74 -> (Obj.repr ((fun dtb_u_u75 -> (let dtb_u_u76 = Obj.obj (dtb_u_u73) in (let dtb_u_u77 = Obj.obj (dtb_u_u74) in ((dtb_u_u76 dtb_u_u75) (dtb_u_u77 dtb_u_u75))))))))) : Obj.t), ((Obj.magic (fun dtb_u_u81 dtb_u_u82 dtb_u_u83 -> (Obj.repr ((fun dtb_u_u84 -> (let dtb_u_u85 = Obj.obj (dtb_u_u82) in (let dtb_u_u86 = Obj.obj (dtb_u_u83) in ((dtb_u_u81 (dtb_u_u85 dtb_u_u84)) (dtb_u_u86 dtb_u_u84))))))))) : Obj.t)))

# 312 "@builtin/Core.vuna"
let v__x61__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Eq_Eq (dtb__7, dtb__8) -> ((dtb__7 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 313 "@builtin/Core.vuna"
let v__x47__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Eq_Eq (dtb__9, dtb__10) -> ((dtb__10 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 317 "@builtin/Core.vuna"
let v__x60_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__11, dtb__12, dtb__13, dtb__14) -> ((dtb__11 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 318 "@builtin/Core.vuna"
let v__x60__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__15, dtb__16, dtb__17, dtb__18) -> ((dtb__16 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 319 "@builtin/Core.vuna"
let v__x62_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__19, dtb__20, dtb__21, dtb__22) -> ((dtb__21 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 320 "@builtin/Core.vuna"
let v__x62__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__23, dtb__24, dtb__25, dtb__26) -> ((dtb__26 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 324 "@builtin/Core.vuna"
let v__x43_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__27, dtb__28, dtb__29, dtb__30) -> ((dtb__27 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 325 "@builtin/Core.vuna"
let v__x45_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__31, dtb__32, dtb__33, dtb__34) -> ((dtb__32 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 326 "@builtin/Core.vuna"
let v__x42_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__35, dtb__36, dtb__37, dtb__38) -> ((dtb__37 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 327 "@builtin/Core.vuna"
let v__x47_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__39, dtb__40, dtb__41, dtb__42) -> ((dtb__42 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 331 "@builtin/Core.vuna"
let v_negate = (fun _ud x0 -> (match _ud with
  | C_Neg_Neg (dtb__43) -> (dtb__43 x0)
  | _ -> failwith "DT: impossible branch"
))

# 335 "@builtin/Core.vuna"
let v_show = (fun _ud x0 -> (match _ud with
  | C_Show_Show (dtb__44) -> (dtb__44 x0)
  | _ -> failwith "DT: impossible branch"
))

# 464 "@builtin/Core.vuna"
let v_Interp_ucb964ee77653e38e_ua = (fun _uctx0 -> (C_Interp_Interp ((fun x -> ((v_show _uctx0) x)))))

# 339 "@builtin/Core.vuna"
let v_fmap = (fun _ud x2 x3 -> (match _ud with
  | C_Functor_Functor (dtb__45) -> (((Obj.magic dtb__45) x2) x3)
  | _ -> failwith "DT: impossible branch"
))

# 343 "@builtin/Core.vuna"
let v_pure = (fun _ud x1 -> (match _ud with
  | C_Applicative_Applicative (dtb__46, dtb__47, dtb__48) -> ((Obj.magic dtb__46) x1)
  | _ -> failwith "DT: impossible branch"
))

# 344 "@builtin/Core.vuna"
let v_ap = (fun _ud x2 x3 -> (match _ud with
  | C_Applicative_Applicative (dtb__49, dtb__50, dtb__51) -> (((Obj.magic dtb__50) x2) x3)
  | _ -> failwith "DT: impossible branch"
))

# 345 "@builtin/Core.vuna"
let v_liftA2 = (fun _ud x3 x4 x5 -> (match _ud with
  | C_Applicative_Applicative (dtb__52, dtb__53, dtb__54) -> ((((Obj.magic dtb__54) x3) x4) x5)
  | _ -> failwith "DT: impossible branch"
))

# 349 "@builtin/Core.vuna"
let v__x62__x62__x61_ = (fun _ud x2 x3 -> (match _ud with
  | C_Monad_Monad (dtb__55) -> (((Obj.magic dtb__55) x2) x3)
  | _ -> failwith "DT: impossible branch"
))

# 353 "@builtin/Core.vuna"
let v_interp = (fun _ud x0 -> (match _ud with
  | C_Interp_Interp (dtb__56) -> (dtb__56 x0)
  | _ -> failwith "DT: impossible branch"
))

# 357 "@builtin/Core.vuna"
let v_fromString = (fun _ud (x0 : string) -> (match _ud with
  | C_FromString_FromString (dtb__57) -> (dtb__57 x0)
  | _ -> failwith "DT: impossible branch"
))

# 361 "@builtin/Core.vuna"
let v_fromInt = (fun _ud (x0 : int) -> (match _ud with
  | C_FromInt_FromInt (dtb__58) -> (dtb__58 x0)
  | _ -> failwith "DT: impossible branch"
))

# 365 "@builtin/Core.vuna"
let v_fromFloat = (fun _ud (x0 : float) -> (match _ud with
  | C_FromFloat_FromFloat (dtb__59) -> (dtb__59 x0)
  | _ -> failwith "DT: impossible branch"
))

# 369 "@builtin/Core.vuna"
let v_getField = (fun _ud x0 -> (match _ud with
  | C_HasField_HasField (dtb__60) -> (dtb__60 x0)
  | _ -> failwith "DT: impossible branch"
))

# 60 "@builtin/Core.vuna"
let v_not = (fun (mc0 : bool) -> (if mc0 then false else true))

# 65 "@builtin/Core.vuna"
let v_and = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then mc1 else false))

# 70 "@builtin/Core.vuna"
let v_or = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then true else mc1))

# 75 "@builtin/Core.vuna"
let v_xor = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then (v_not mc1) else mc1))

# 80 "@builtin/Core.vuna"
let v_bool = (fun mc0 mc1 (mc2 : bool) -> (if mc2 then mc1 else mc0))

# 90 "@builtin/Core.vuna"
let v_plus = bi_natAdd

# 94 "@builtin/Core.vuna"
let v_minus = bi_natSub

# 98 "@builtin/Core.vuna"
let v_mult = bi_natMul

# 102 "@builtin/Core.vuna"
let v_toInt = bi_natToInt

# 410 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Nat = (C_Show_Show ((fun n -> (string_of_int (v_toInt n)))))

# 116 "@builtin/Core.vuna"
let v_finToNat = (fun (mc0 : int) -> (let dtnat__61 = mc0 in (if (dtnat__61 = 0) then 0 else (let dtb__62 = (dtnat__61 - 1) in (bi_natSucc (bi_natToInt dtb__62))))))

# 413 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Fin_un = (C_Show_Show ((fun j -> (string_of_int (bi_natToInt j)))))

# 134 "@builtin/Core.vuna"
let[@tail_mod_cons] rec v_vecToList = (fun mc0 -> (if ((bi_eq_int (Array.length mc0)) 0) then C_List_Nil else (let dtb__63 = ((Array.get mc0) 0) in (let dtb__64 = ((dtp_arrayRemoveAt mc0) 0) in (C_List__x58__x58_ (dtb__63, (v_vecToList dtb__64)))))))

# 148 "@builtin/Core.vuna"
let v__x36_ = (fun f x -> (f x))

# 152 "@builtin/Core.vuna"
let v__x124__x62_ = (fun x f -> (f x))

# 182 "@builtin/Core.vuna"
let v_effUnit = C_EffUnit_MkEffUnit

# 192 "@builtin/Core.vuna"
let v_effPrim = (fun dtb_u_u269 -> (Obj.repr ((fun dtb_u_u270 -> (dtb_u_u269 v_effUnit)))))

# 192 "@builtin/Core.vuna"
let v_effPrim_u_udirect = (fun f _u_ueffTok -> (f v_effUnit))

# 196 "@builtin/Core.vuna"
let v_runThunk = (fun e -> (let dtb__65 = Obj.obj (e) in dtb__65))

# 202 "@builtin/Core.vuna"
let v_effThunk = v_runThunk

# 206 "@builtin/Core.vuna"
let v_runEff = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 210 "@builtin/Core.vuna"
let v_effRun = v_runEff

# 214 "@builtin/Core.vuna"
let v_runPure = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 218 "@builtin/Core.vuna"
let v_runMain = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 224 "@builtin/Core.vuna"
let v_joinEff = (fun dtb_u_u290 -> (Obj.repr ((fun dtb_u_u291 -> (let dtb_u_u292 = Obj.obj (dtb_u_u290) in (let dtb_u_u293 = Obj.obj ((dtb_u_u292 dtb_u_u291)) in (dtb_u_u293 dtb_u_u291)))))))

# 224 "@builtin/Core.vuna"
let v_joinEff_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u292 = Obj.obj (m) in (let dtb_u_u293 = Obj.obj ((dtb_u_u292 _u_ueffTok)) in (dtb_u_u293 _u_ueffTok))))

# 237 "@builtin/Core.vuna"
let v_joinEffNilOuter = (fun dtb_u_u296 -> (Obj.repr ((fun dtb_u_u297 -> (let dtb_u_u298 = Obj.obj (dtb_u_u296) in (let dtb_u_u299 = Obj.obj ((dtb_u_u298 dtb_u_u297)) in (dtb_u_u299 dtb_u_u297)))))))

# 237 "@builtin/Core.vuna"
let v_joinEffNilOuter_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u298 = Obj.obj (m) in (let dtb_u_u299 = Obj.obj ((dtb_u_u298 _u_ueffTok)) in (dtb_u_u299 _u_ueffTok))))

# 250 "@builtin/Core.vuna"
let v_joinEffNilInner = (fun dtb_u_u302 -> (Obj.repr ((fun dtb_u_u303 -> (let dtb_u_u304 = Obj.obj (dtb_u_u302) in (let dtb_u_u305 = Obj.obj ((dtb_u_u304 dtb_u_u303)) in (dtb_u_u305 dtb_u_u303)))))))

# 250 "@builtin/Core.vuna"
let v_joinEffNilInner_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u304 = Obj.obj (m) in (let dtb_u_u305 = Obj.obj ((dtb_u_u304 _u_ueffTok)) in (dtb_u_u305 _u_ueffTok))))

# 262 "@builtin/Core.vuna"
let v_dropEffHead = (fun dtb_u_u309 -> (let dtb_u_u310 = Obj.obj (dtb_u_u309) in (Obj.repr (dtb_u_u310))))

# 262 "@builtin/Core.vuna"
let v_dropEffHead_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u310 = Obj.obj (comp) in ((Obj.magic (Obj.repr (dtb_u_u310))) _u_ueffTok)))

# 269 "@builtin/Core.vuna"
let v_weakenRow = (fun (dtb_u_u312 : t_Row) dtb_u_u314 -> (Obj.repr ((fun dtb_u_u315 -> (let dtb_u_u316 = Obj.obj (dtb_u_u314) in (dtb_u_u316 dtb_u_u315))))))

# 269 "@builtin/Core.vuna"
let v_weakenRow_u_udirect = (fun (_u : t_Row) e _u_ueffTok -> (let dtb_u_u316 = Obj.obj (e) in (dtb_u_u316 _u_ueffTok)))

# 278 "@builtin/Core.vuna"
let v_raise = (fun dtb_u_u319 -> (Obj.repr ((fun dtb_u_u320 -> (let dtb_u_u321 = Obj.obj (dtb_u_u319) in (dtb_u_u321 dtb_u_u320))))))

# 278 "@builtin/Core.vuna"
let v_raise_u_udirect = (fun e _u_ueffTok -> (let dtb_u_u321 = Obj.obj (e) in (dtb_u_u321 _u_ueffTok)))

# 288 "@builtin/Core.vuna"
let v_raiseTo = (fun (dtb_u_u322 : t_Row) dtb_u_u324 -> (Obj.repr ((fun dtb_u_u325 -> (let dtb_u_u326 = Obj.obj (dtb_u_u324) in (dtb_u_u326 dtb_u_u325))))))

# 288 "@builtin/Core.vuna"
let v_raiseTo_u_udirect = (fun (_u : t_Row) e _u_ueffTok -> (let dtb_u_u326 = Obj.obj (e) in (dtb_u_u326 _u_ueffTok)))

# 297 "@builtin/Core.vuna"
let v_weaken = (fun dtb_u_u330 -> (let dtb_u_u331 = Obj.obj (dtb_u_u330) in (Obj.repr (dtb_u_u331))))

# 297 "@builtin/Core.vuna"
let v_weaken_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u331 = Obj.obj (comp) in ((Obj.magic (Obj.repr (dtb_u_u331))) _u_ueffTok)))

# 376 "@builtin/Core.vuna"
let rec v_showParts = (fun _uctx0 mc0 -> (match mc0 with
  | C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__78 with
  | C_List_Nil -> (((v_show _uctx0) dtb__77) ^ "]")
  | _ -> (String.concat "" [((v_show _uctx0) dtb__77); ", "; ((v_showParts _uctx0) dtb__78)])
)
  | C_List_Nil -> "]"
  | _ -> failwith "DT: impossible branch"
))

# 380 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_List_ua = (fun _uctx0 -> (C_Show_Show ((fun xs -> ("[" ^ ((v_showParts _uctx0) xs))))))

# 383 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Vec_un_ua = (fun _uctx0 -> (C_Show_Show ((fun xs -> ((v_show (v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_List_ua _uctx0)) (v_vecToList xs))))))

# 389 "@builtin/Core.vuna"
let rec v_showArrayParts = (fun _uctx0 xs (i : int) (k : int) -> (if (k <= 0) then "]" else (if (k = 1) then (((v_show _uctx0) ((Array.get xs) i)) ^ "]") else (String.concat "" [((v_show _uctx0) ((Array.get xs) i)); ", "; ((((v_showArrayParts _uctx0) xs) (i + 1)) (k - 1))]))))

# 397 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Array_ua = (fun _uctx0 -> (C_Show_Show ((fun xs -> ("[" ^ ((((v_showArrayParts _uctx0) xs) 0) (Array.length xs)))))))

# 518 "@builtin/Core.vuna"
let v_sendCoreId = (fun (dtb_u_u356 : string) (dtb_u_u357 : string) (dtb_u_u358 : int) (dtb_u_u359 : int) dtb_u_u360 -> (Obj.repr ((fun dtb_u_u361 -> ((((((fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v)))) dtb_u_u356) dtb_u_u357) dtb_u_u358) dtb_u_u359) dtb_u_u360)))))

# 518 "@builtin/Core.vuna"
let v_sendCoreId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) o _u_ueffTok -> ((((((fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v)))) key) name) keyId) nameId) o))

# 522 "@builtin/Core.vuna"
let v_handleCoreId = (fun (dtb_u_u368 : string) (dtb_u_u369 : string) (dtb_u_u370 : int) (dtb_u_u371 : int) dtb_u_u372 dtb_u_u373 dtb_u_u374 -> (Obj.repr ((fun dtb_u_u375 -> (let dtb_u_u376 = Obj.obj (dtb_u_u374) in ((((((((dtp_effect_handle_id dtb_u_u368) dtb_u_u369) dtb_u_u370) dtb_u_u371) dtb_u_u372) dtb_u_u373) dtb_u_u376) dtb_u_u375))))))

# 522 "@builtin/Core.vuna"
let v_handleCoreId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> (let dtb_u_u376 = Obj.obj (comp) in ((((((((dtp_effect_handle_id key) name) keyId) nameId) ret) opH) dtb_u_u376) _u_ueffTok)))

# 531 "@builtin/Core.vuna"
let v_handleCoreAtId = (fun (dtb_u_u383 : string) (dtb_u_u384 : string) (dtb_u_u385 : int) (dtb_u_u386 : int) dtb_u_u387 dtb_u_u388 dtb_u_u389 -> (Obj.repr ((fun dtb_u_u390 -> (let dtb_u_u391 = Obj.obj (dtb_u_u389) in ((((((((dtp_effect_handle_id dtb_u_u383) dtb_u_u384) dtb_u_u385) dtb_u_u386) dtb_u_u387) dtb_u_u388) dtb_u_u391) dtb_u_u390))))))

# 531 "@builtin/Core.vuna"
let v_handleCoreAtId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> (let dtb_u_u391 = Obj.obj (comp) in ((((((((dtp_effect_handle_id key) name) keyId) nameId) ret) opH) dtb_u_u391) _u_ueffTok)))
