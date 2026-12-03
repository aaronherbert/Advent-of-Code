lines <- readLines(file('stdin'))
lines <- trimws(lines)
lines <- lines[nchar(lines) > 0]
n <- length(lines)
m <- nchar(lines[1])
G <- matrix(0, n, m)
for (i in seq_len(n)) G[i, ] <- as.numeric(strsplit(lines[i], "")[[1]] == "#")
p1 <- 0
p2 <- 0
for (a in 1:max(n, m)) {
  for (b in 0:max(n, m)) {
    if (a + b > n - 1) break
    if (b > m - 1 - a) break
    ys <- 1:(n - a - b)
    xs <- (b + 1):(m - a)
    s <- sum(G[ys, xs] * G[ys + b, xs + a] * G[ys + b + a, xs + a - b] * G[ys + a, xs - b])
    p2 <- p2 + s
    if (b == 0) p1 <- p1 + s
  }
}
cat(sprintf('%.0f', p1), '\n', sep = '')
cat(sprintf('%.0f', p2), '\n', sep = '')
