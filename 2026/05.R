readLines("05_input.txt") # honestly it's more reasonable to hardcode

buttons <- list(
  # ops with 10L leverage decimal place value
  five = \(d) 10L * d + 5L,
  nine = \(d) 10L * d + 9L,
  times_six = \(d) d * 6L,
  times_seven = \(d) d * 7L,
  div_two = \(d) d %/% 2L,
  bksp = \(d) d %/% 10L,
  oct = \(d) as.integer(as.character(as.octmode(d))), # R being R ':)
  zero_to_eight = \(d) as.integer(chartr("0", "8", d)),
  one_to_nine = \(d) as.integer(chartr("1", "9", d))
)

try_all_buttons <- function(displays) {
  results <- sapply(buttons, \(button) button(displays))
  unique(c(results)) # at most == exactly since bksp & times_* at 0 do nothing
}

sum(Reduce(\(ds, i) try_all_buttons(ds), 1:3, init = 0)) # Part 1

seen_displays <- 0

repeat {
  next_displays <- try_all_buttons(seen_displays)
  next_displays <- next_displays[next_displays <= 9999]

  if (length(next_displays) == length(seen_displays)) {
    break
  }

  seen_displays <- next_displays
}

sum(seen_displays) # Part 2
