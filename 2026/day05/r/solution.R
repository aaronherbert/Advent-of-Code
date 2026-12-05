inp <- paste(readLines(file('stdin')), collapse = " ")
btn <- regmatches(inp, gregexpr("\\[[^]]*\\]", inp))[[1]]
btn <- substr(btn, 2, nchar(btn) - 1)

apply_b <- function(v, b) {
  s <- sprintf("%.0f", v)
  if (grepl("^[0-9]+$", b)) {
    if (v == 0) return(as.numeric(b))
    return(as.numeric(paste0(s, b)))
  }
  if (substr(b, 1, 1) == "*") return(v * as.numeric(substring(b, 2)))
  if (substr(b, 1, 1) == "/") return(floor(v / as.numeric(substring(b, 2))))
  if (grepl("->", b, fixed = TRUE)) {
    p <- strsplit(b, "->", fixed = TRUE)[[1]]
    a <- p[1]
    bb <- if (length(p) > 1) p[2] else ""
    r <- as.numeric(gsub(a, bb, s, fixed = TRUE))
    if (is.na(r)) r <- 0
    return(r)
  }
  if (b == "oct") {
    if (v == 0) return(0)
    d <- character(0)
    x <- v
    while (x > 0) {
      d <- c(as.character(x %% 8), d)
      x <- x %/% 8
    }
    return(as.numeric(paste(d, collapse = "")))
  }
  if (b == "bksp") {
    if (nchar(s) <= 1) return(0)
    return(as.numeric(substr(s, 1, nchar(s) - 1)))
  }
  v
}

# Part 1
cur <- 0
all <- 0
for (i in 1:3) {
  nw <- numeric(0)
  for (v in cur) for (b in btn) nw <- c(nw, apply_b(v, b))
  nw <- unique(nw)
  all <- union(all, nw)
  cur <- nw
}
p1 <- sum(all)

# Part 2
vis <- logical(10000)
vis[1] <- TRUE
queue <- 0
while (length(queue) > 0) {
  v <- queue[length(queue)]
  queue <- queue[-length(queue)]
  for (b in btn) {
    r <- apply_b(v, b)
    if (r > 9999) r <- v
    if (!vis[r + 1]) {
      vis[r + 1] <- TRUE
      queue <- c(queue, r)
    }
  }
}
p2 <- sum(which(vis) - 1)

cat(sprintf("%.0f", p1), "\n", sep = "")
cat(sprintf("%.0f", p2), "\n", sep = "")
