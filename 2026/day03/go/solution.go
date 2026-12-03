package main

import (
	"bufio"
	"fmt"
	"os"
)

func main() {
	sc := bufio.NewScanner(os.Stdin)
	sc.Buffer(make([]byte, 1<<20), 1<<26)
	var rows []string
	W := 0
	for sc.Scan() {
		s := sc.Text()
		if len(s) == 0 {
			continue
		}
		rows = append(rows, s)
		if len(s) > W {
			W = len(s)
		}
	}
	H := len(rows)
	g := make([]bool, W*H)
	for y, r := range rows {
		for x := 0; x < len(r); x++ {
			g[y*W+x] = r[x] == '#'
		}
	}
	p1, p2 := 0, 0
	for y := 0; y < H; y++ {
		for x := 0; x < W; x++ {
			if !g[y*W+x] {
				continue
			}
			for a := 1; x+a < W; a++ {
				mb := H - 1 - y - a
				if x < mb {
					mb = x
				}
				for b := 0; b <= mb; b++ {
					if g[(y+b)*W+x+a] && g[(y+b+a)*W+x+a-b] && g[(y+a)*W+x-b] {
						p2++
						if b == 0 {
							p1++
						}
					}
				}
			}
		}
	}
	fmt.Println(p1)
	fmt.Println(p2)
}
