library(dplyr)

grid <- do.call(rbind, strsplit(readLines("03_input.txt"), "")) == "#"
trees <- as_tibble(which(grid, arr.ind = TRUE))

squares <- trees |>
  inner_join(
    trees,
    by = join_by(x$row <= y$row, x$col < y$col),
    suffix = c("_start", "_end")
  ) |> # 2 trees on the same top edge, allowing a downward slope
  mutate(
    row_step = row_end - row_start,
    col_step = col_end - col_start,
    third_row = row_start + col_step,
    third_col = col_start - row_step,
    fourth_row = row_end + col_step,
    fourth_col = col_end - row_step
  ) |> # candidates to check
  semi_join(trees, by = join_by(third_row == row, third_col == col)) |>
  semi_join(trees, by = join_by(fourth_row == row, fourth_col == col))

sum(squares$row_step == 0) # Part 1
nrow(squares) # Part 2
