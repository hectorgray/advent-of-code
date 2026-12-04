product_of_ids <- function(select) {
  readLines("01_input.txt") |>
    table() |>
    sort() |>
    select(3) |>
    names() |>
    as.integer() |>
    prod()
}

product_of_ids(tail) # Part 1
product_of_ids(head) # Part 2
