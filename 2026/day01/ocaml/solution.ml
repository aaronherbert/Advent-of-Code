let () =
  let s = In_channel.input_all stdin in
  let toks = String.split_on_char '\n' s
    |> List.map String.trim
    |> List.filter (fun x -> x <> "") in
  let h = Hashtbl.create 1024 in
  List.iter (fun t ->
    let v = int_of_string t in
    let c = try Hashtbl.find h v with Not_found -> 0 in
    Hashtbl.replace h v (c+1)) toks;
  let l = Hashtbl.fold (fun k c acc -> (c,k)::acc) h [] in
  let asc = List.sort compare l in
  let rec take n = function
    | x::r when n > 0 -> x :: take (n-1) r
    | _ -> [] in
  let prod xs = List.fold_left (fun a (_,k) -> a*k) 1 xs in
  let least = take 3 asc in
  let most = take 3 (List.rev asc) in
  Printf.printf "%d\n%d\n" (prod most) (prod least)
