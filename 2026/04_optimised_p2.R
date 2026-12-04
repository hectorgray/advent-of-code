# Clifford & Clifford's algorithm, don't ask me!
# Ref: https://ics.uci.edu/~goodrich/teach/cs262P/notes/StringMatchingWithFFT
sdwm <- function(pattern, text) {
  m <- length(pattern)
  n <- length(text)

  if (m > n) {
    return(integer())
  }

  alphabet <- setdiff(c(pattern, text), "?")
  p <- match(pattern, alphabet, nomatch = 0)
  t <- match(text, alphabet, nomatch = 0)

  scores <- convolve(t, p^3, type = "open") - # note arg order matters for m:n
    2 * convolve(t^2, p^2, type = "open") +
    convolve(t^3, p, type = "open")

  which(round(scores[m:n]) == 0) - 1L # as in the paper
}

barcode <- unlist(strsplit(readLines("04_input.txt"), ""))
n <- length(barcode)
good_shifts <- sdwm(barcode, c(barcode, rep("?", n - 1)))

for (k in seq_len(n)) {
  if (all(seq(0, n - 1, by = k) %in% good_shifts)) {
    print(k)
    break
  }
}
