package main

import (
	"fmt"
	"io"
	"os"
	"strings"
)

func minPeriod(s string) int {
	n := len(s)
	if n == 0 {
		return 0
	}
	val := make([]byte, n+1)
	stamp := make([]int, n+1)
	for p := 1; p <= n; p++ {
		ok := true
		j := 0
		for i := 0; i < n; i++ {
			c := s[i]
			if c != '?' {
				if stamp[j] != p {
					stamp[j] = p
					val[j] = c
				} else if val[j] != c {
					ok = false
					break
				}
			}
			j++
			if j == p {
				j = 0
			}
		}
		if ok {
			return p
		}
	}
	return n
}

func main() {
	data, _ := io.ReadAll(os.Stdin)
	lines := strings.Fields(string(data))
	total := 0
	var sb strings.Builder
	for _, l := range lines {
		total += minPeriod(l)
		sb.WriteString(l)
	}
	fmt.Println(total)
	fmt.Println(minPeriod(sb.String()))
}
