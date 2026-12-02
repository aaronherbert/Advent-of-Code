let idx ch = match ch with
  | 'r' -> 0 | 'o' -> 1 | 'y' -> 2 | 'g' -> 3 | 'b' -> 4 | 'v' -> 5
  | _ -> -1

let () =
  let s = In_channel.input_all stdin in
  let cs = ref [] in
  String.iter (fun ch -> let i = idx ch in if i >= 0 then cs := i :: !cs) s;
  let prog = List.rev !cs in
  let pos = ref 0 and sum = ref 0 in
  let cnt = Array.make 6 0 in
  List.iter (fun c ->
    let d = (((c - !pos) mod 6) + 6) mod 6 in
    let d = if d = 0 then 6 else d in
    sum := !sum + d;
    pos := c;
    cnt.(c) <- cnt.(c) + 1) prog;
  let n = List.length prog in
  let pos = ref 0 and sum2 = ref 0 in
  for _ = 1 to n do
    let found = ref false in
    let k = ref 0 in
    while not !found do
      let c = (((!pos - !k) mod 6) + 6) mod 6 in
      if cnt.(c) > 0 then begin
        found := true;
        cnt.(c) <- cnt.(c) - 1;
        sum2 := !sum2 + (6 - !k);
        pos := c
      end else incr k
    done
  done;
  Printf.printf "%d\n%d\n" !sum !sum2
