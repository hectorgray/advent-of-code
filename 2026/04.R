min_instructions <- function(barcode) {
  candidates <- seq_along(barcode)
  known_pos <- which(barcode != "?")
  known_colours <- barcode[known_pos]

  pos_dists <- abs(outer(known_pos, known_pos, "-"))
  diff_colours <- outer(known_colours, known_colours, "!=")
  conflict_dists <- unique(pos_dists[diff_colours])

  length_conflicts <- outer(conflict_dists, candidates, "%%") == 0
  min(candidates[colSums(length_conflicts) == 0])
} # `outer` ends up being expensive for p2 but within reason

barcodes <- strsplit(readLines("04_input.txt"), "")
sum(sapply(barcodes, min_instructions)) # Part 1
min_instructions(unlist(barcodes)) # Part 2
