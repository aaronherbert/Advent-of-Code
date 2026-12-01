import java.io.*;
import java.util.*;

public class Solution {
    public static void main(String[] args) throws IOException {
        BufferedReader br = new BufferedReader(new InputStreamReader(System.in));
        Map<Long, Integer> cnt = new HashMap<>();
        String line;
        while ((line = br.readLine()) != null) {
            line = line.trim();
            if (line.isEmpty()) continue;
            cnt.merge(Long.parseLong(line), 1, Integer::sum);
        }
        List<Map.Entry<Long, Integer>> list = new ArrayList<>(cnt.entrySet());
        list.sort((a, b) -> Integer.compare(b.getValue(), a.getValue()));
        long p1 = 1, p2 = 1;
        int n = list.size();
        for (int i = 0; i < 3 && i < n; i++) {
            p1 *= list.get(i).getKey();
            p2 *= list.get(n - 1 - i).getKey();
        }
        System.out.println(p1);
        System.out.println(p2);
    }
}
