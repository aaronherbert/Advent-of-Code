package main

import (
	"fmt"
	"io"
	"os"
	"strconv"
	"strings"
)

type btn struct {
	kind string
	a, b string
	n    int64
}

func apply(v int64, bt btn) int64 {
	s := strconv.FormatInt(v, 10)
	switch bt.kind {
	case "app":
		if v == 0 {
			return bt.n
		}
		r, _ := strconv.ParseInt(s+bt.a, 10, 64)
		return r
	case "mul":
		return v * bt.n
	case "div":
		return v / bt.n
	case "rep":
		r, _ := strconv.ParseInt(strings.ReplaceAll(s, bt.a, bt.b), 10, 64)
		return r
	case "oct":
		r, _ := strconv.ParseInt(strconv.FormatInt(v, 8), 10, 64)
		return r
	case "bksp":
		if len(s) <= 1 {
			return 0
		}
		r, _ := strconv.ParseInt(s[:len(s)-1], 10, 64)
		return r
	}
	return v
}

func main() {
	data, _ := io.ReadAll(os.Stdin)
	var bs []btn
	for _, f := range strings.Fields(string(data)) {
		f = strings.Trim(f, "[]")
		switch {
		case f == "oct":
			bs = append(bs, btn{kind: "oct"})
		case f == "bksp":
			bs = append(bs, btn{kind: "bksp"})
		case strings.Contains(f, "->"):
			p := strings.SplitN(f, "->", 2)
			bs = append(bs, btn{kind: "rep", a: p[0], b: p[1]})
		case strings.HasPrefix(f, "*"):
			n, _ := strconv.ParseInt(f[1:], 10, 64)
			bs = append(bs, btn{kind: "mul", n: n})
		case strings.HasPrefix(f, "/"):
			n, _ := strconv.ParseInt(f[1:], 10, 64)
			bs = append(bs, btn{kind: "div", n: n})
		case len(f) > 0:
			n, _ := strconv.ParseInt(f, 10, 64)
			bs = append(bs, btn{kind: "app", a: f, n: n})
		}
	}
	// part 1
	seen := map[int64]bool{0: true}
	front := []int64{0}
	for d := 0; d < 3; d++ {
		var nxt []int64
		for _, v := range front {
			for _, b := range bs {
				w := apply(v, b)
				if !seen[w] {
					seen[w] = true
					nxt = append(nxt, w)
				}
			}
		}
		front = nxt
	}
	var s1 int64
	for v := range seen {
		s1 += v
	}
	// part 2
	seen2 := map[int64]bool{0: true}
	q := []int64{0}
	for len(q) > 0 {
		v := q[len(q)-1]
		q = q[:len(q)-1]
		for _, b := range bs {
			w := apply(v, b)
			if w >= 10000 || w < 0 {
				continue
			}
			if !seen2[w] {
				seen2[w] = true
				q = append(q, w)
			}
		}
	}
	var s2 int64
	for v := range seen2 {
		s2 += v
	}
	fmt.Println(s1)
	fmt.Println(s2)
}
