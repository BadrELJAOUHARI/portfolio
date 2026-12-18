# roundR

Exercise Week 6 by Badr El Jaouhari

An R package developed following the guided tutorial on R package development to provide an alternative to R's default rounding function.

## Example

The function `round_to_integer()` rounds halfway values to the larger integer, while base R rounds them to the nearest even integer.

| Input | `round()` | `round_to_integer()` |
| ---: | ---: | ---: |
| -2.5 | -2 | -2 |
| 0.49 | 0 | 0 |
| 0.5 | 0 | 1 |
| 1.5 | 2 | 2 |
| 2.5 | 2 | 3 |
