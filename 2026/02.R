pattern <- c("r", "o", "y", "g", "b", "v")

distance <- function(from, to) {
  steps <- match(to, pattern) - match(from, pattern)
  (steps - 1) %% length(pattern) + 1 # accounts for x -> x
}

total_steps <- function(program) {
  from <- head(c("r", program), -1)
  sum(distance(from, program))
}

program <- strsplit(readLines("02_input.txt"), "")[[1]]
total_steps(program) # Part 1

priority <- setNames(distance("r", pattern), pattern)
new_program <- program[order(priority[program], decreasing = TRUE)]
total_steps(new_program) # Part 2
