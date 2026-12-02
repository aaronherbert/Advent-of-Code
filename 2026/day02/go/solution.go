package main

import (
	"fmt"
	"io"
	"os"
	"strings"
)

func main() {
	data, _ := io.ReadAll(os.Stdin)
	s := strings.TrimSpace(string(data))
	var cnt [6]int
	var seq []int
	for _, ch := range s {
		i := strings.IndexRune("roygbv", ch)
		if i >= 0 {
			seq = append(seq, i)
			cnt[i]++
		}
	}
	var p1 int64
	p := 0
	for _, c := range seq {
		d := ((c - p) % 6 + 6) % 6
		if d == 0 {
			d = 6
		}
		p1 += int64(d)
		p = c
	}
	var p2 int64
	p = 0
	for range seq {
		for d := 6; d >= 1; d-- {
			c := (p + d) % 6
			if cnt[c] > 0 {
				cnt[c]--
				p2 += int64(d)
				p = c
				break
			}
		}
	}
	fmt.Println(p1)
	fmt.Println(p2)
}
