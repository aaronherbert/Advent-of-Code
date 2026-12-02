x <- readLines(file('stdin'))
s <- paste(x, collapse = "")
ch <- strsplit(s, "")[[1]]
codes <- match(ch, c("r","o","y","g","b","v")) - 1
codes <- codes[!is.na(codes)]
prev <- c(0, codes[-length(codes)])
d <- (codes - prev) %% 6
d[d == 0] <- 6
p1 <- sum(as.numeric(d))

cnt <- tabulate(codes + 1, nbins = 6)
rem <- length(codes)
p <- 0
total <- 0
while (rem > 0) {
  for (dd in 6:1) {
    col <- (p + dd) %% 6
    if (cnt[col + 1] > 0) {
      if (dd == 6) {
        k <- cnt[col + 1]
        total <- total + 6 * k
        cnt[col + 1] <- 0
        rem <- rem - k
      } else {
        total <- total + dd
        cnt[col + 1] <- cnt[col + 1] - 1
        rem <- rem - 1
      }
      p <- col
      break
    }
  }
}
cat(sprintf('%.0f', p1), '\n', sep = '')
cat(sprintf('%.0f', total), '\n', sep = '')
