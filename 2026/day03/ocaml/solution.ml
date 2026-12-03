let () =
  let s = In_channel.input_all stdin in
  let lines = List.filter (fun l -> String.trim l <> "") (String.split_on_char '\n' s) in
  let g = Array.of_list (List.map String.trim lines) in
  let h = Array.length g in
  let w = if h > 0 then String.length g.(0) else 0 in
  let tree x y = x >= 0 && y >= 0 && y < h && x < w && g.(y).[x] = '#' in
  let xs = ref [] in
  for y = h - 1 downto 0 do
    for x = w - 1 downto 0 do
      if g.(y).[x] = '#' then xs := (x, y) :: !xs
    done
  done;
  let pts = Array.of_list !xs in
  let n = Array.length pts in
  let p1 = ref 0 in
  Array.iter (fun (x, y) ->
    let k = ref 1 in
    while x + !k < w && y + !k < h do
      if tree (x + !k) y && tree x (y + !k) && tree (x + !k) (y + !k) then incr p1;
      incr k
    done) pts;
  let c = ref 0 in
  for i = 0 to n - 1 do
    let (ax, ay) = pts.(i) in
    for j = 0 to n - 1 do
      if i <> j then begin
        let (bx, by) = pts.(j) in
        let dx = bx - ax and dy = by - ay in
        let rx = -dy and ry = dx in
        if tree (bx + rx) (by + ry) && tree (ax + rx) (ay + ry) then incr c
      end
    done
  done;
  Printf.printf "%d\n%d\n" !p1 (!c / 4)
