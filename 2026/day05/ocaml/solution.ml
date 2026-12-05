let () =
  let s = In_channel.input_all stdin in
  let re = Str.regexp "\\[\\([^]]*\\)\\]" in
  let btns = ref [] in
  let pos = ref 0 in
  (try
     while true do
       let p = Str.search_forward re s !pos in
       btns := Str.matched_group 1 s :: !btns;
       pos := p + String.length (Str.matched_string s)
     done
   with Not_found -> ());
  let btns = List.rev !btns in
  let replace str a b =
    let la = String.length a and n = String.length str in
    let buf = Buffer.create 16 in
    let i = ref 0 in
    while !i < n do
      if la > 0 && !i + la <= n && String.sub str !i la = a then begin
        Buffer.add_string buf b; i := !i + la end
      else begin Buffer.add_char buf str.[!i]; incr i end
    done;
    Buffer.contents buf in
  let mk b : int -> int =
    let n = String.length b in
    if b = "oct" then (fun v -> int_of_string (Printf.sprintf "%o" v))
    else if b = "bksp" then (fun v -> v / 10)
    else if (match Str.bounded_split_delim (Str.regexp_string "->") b 2 with [_;_] -> true | _ -> false) then begin
      match Str.bounded_split_delim (Str.regexp_string "->") b 2 with
      | [a; c] -> (fun v ->
          let r = replace (string_of_int v) a c in
          if r = "" then 0 else int_of_string r)
      | _ -> assert false
    end
    else if b.[0] = '*' then begin
      let a = int_of_string (String.sub b 1 (n-1)) in (fun v -> v * a) end
    else if b.[0] = '/' then begin
      let a = int_of_string (String.sub b 1 (n-1)) in (fun v -> v / a) end
    else begin
      let a = int_of_string b in
      (fun v -> if v = 0 then a else int_of_string (string_of_int v ^ b))
    end in
  let fs = List.map mk btns in
  (* part 1 *)
  let seen = Hashtbl.create 1024 in
  Hashtbl.replace seen 0 ();
  let cur = ref [0] in
  for _ = 1 to 3 do
    let nw = ref [] in
    List.iter (fun v ->
      List.iter (fun f ->
        let r = f v in
        if not (Hashtbl.mem seen r) then begin
          Hashtbl.replace seen r (); nw := r :: !nw end) fs) !cur;
    cur := !nw
  done;
  let p1 = Hashtbl.fold (fun k () a -> a + k) seen 0 in
  (* part 2 *)
  let vis = Array.make 10000 false in
  vis.(0) <- true;
  let stack = ref [0] in
  while !stack <> [] do
    match !stack with
    | [] -> ()
    | v :: rest ->
      stack := rest;
      List.iter (fun f ->
        let r = f v in
        let r = if r > 9999 then v else r in
        if not vis.(r) then begin vis.(r) <- true; stack := r :: !stack end) fs
  done;
  let p2 = ref 0 in
  Array.iteri (fun i b -> if b then p2 := !p2 + i) vis;
  Printf.printf "%d\n%d\n" p1 !p2
