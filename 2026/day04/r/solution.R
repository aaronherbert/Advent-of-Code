lines <- readLines(file('stdin'))
lines <- trimws(lines)
lines <- lines[nchar(lines) > 0]

f <- function(s) {
  v <- utf8ToInt(s)
  n <- length(v)
  idx <- which(v != 63L)
  if (length(idx) == 0) return(1)
  code <- v[idx] %% 16L
  pos <- idx - 1L
  for (p in 1:n) {
    r <- pos %% p
    k <- r * 128L + utf8ToInt("a")[1] * 0L + v[idx]
    if (length(unique(k)) == length(unique(r))) return(p)
  }
  n
}

p1 <- sum(vapply(lines, f, numeric(1)))
p2 <- f(paste(lines, collapse = ""))
cat(format(p1, scientific = FALSE), '\n', sep = '')
cat(format(p2, scientific = FALSE), '\n', sep = '')
