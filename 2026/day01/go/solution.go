package main

import (
	"fmt"
	"io"
	"os"
	"sort"
	"strconv"
	"strings"
)

func main() {
	data, _ := io.ReadAll(os.Stdin)
	cnt := map[int]int{}
	for _, f := range strings.Fields(string(data)) {
		v, err := strconv.Atoi(f)
		if err == nil {
			cnt[v]++
		}
	}
	ids := make([]int, 0, len(cnt))
	for k := range cnt {
		ids = append(ids, k)
	}
	sort.Slice(ids, func(i, j int) bool {
		if cnt[ids[i]] != cnt[ids[j]] {
			return cnt[ids[i]] > cnt[ids[j]]
		}
		return ids[i] < ids[j]
	})
	n := len(ids)
	p1, p2 := 1, 1
	for i := 0; i < 3 && i < n; i++ {
		p1 *= ids[i]
		p2 *= ids[n-1-i]
	}
	fmt.Println(p1)
	fmt.Println(p2)
}
