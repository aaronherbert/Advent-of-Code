let solve s =
  let n = String.length s in
  if n = 0 then 0
  else begin
    let buf = Bytes.make (n + 1) '\000' in
    let ok p =
      Bytes.fill buf 0 p '\000';
      let r = ref 0 in
      let good = ref true in
      let i = ref 0 in
      while !good && !i < n do
        let c = String.unsafe_get s !i in
        if c <> '?' then begin
          let b = Bytes.unsafe_get buf !r in
          if b = '\000' then Bytes.unsafe_set buf !r c
          else if b <> c then good := false
        end;
        incr r;
        if !r = p then r := 0;
        incr i
      done;
      !good
    in
    let p = ref 1 in
    while not (ok !p) do incr p done;
    !p
  end

let () =
  let inp = In_channel.input_all stdin in
  let lines =
    String.split_on_char '\n' inp
    |> List.map String.trim
    |> List.filter (fun l -> l <> "")
  in
  let p1 = List.fold_left (fun a l -> a + solve l) 0 lines in
  let p2 = solve (String.concat "" lines) in
  Printf.printf "%d\n%d\n" p1 p2
