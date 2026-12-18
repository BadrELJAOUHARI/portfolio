# roundR

Exercise 6.3 · Badr El Jaouhari

The function `round_to_integer()` chooses the larger integer when a number
falls exactly halfway between two integers. Base R chooses the even integer.

| Input | `round()` | `round_to_integer()` |
| ---: | ---: | ---: |
| -2.5 | -2 | -2 |
| 0.49 | 0 | 0 |
| 0.5 | 0 | 1 |
| 1.5 | 2 | 2 |
| 2.5 | 2 | 3 |

## Try it in RStudio

Open `roundR.Rproj`. If needed, install the development tools once with
`install.packages(c("devtools", "dplyr", "testthat"))`. Then run the following
commands in the R console.

```r
devtools::load_all()
x <- c(0.5, 1.5, 2.5, 3.5)
round(x)
# [1] 0 2 2 4
round_to_integer(x)
# [1] 1 2 3 4
round_to_integer(c(0.49, 1.49, 2.49, 3.49))
# [1] 0 1 2 3
```

## Check and install

```r
devtools::test()
devtools::check()
devtools::install()
```

In a new R session, run `library(roundR)` and open `?round_to_integer`
for the help page.

Based on [Part 1 of the R package development tutorial](https://mlarpis.github.io/pkg-dev/01_basics.html)
by Gerko Vink and Hanne Oberman, Utrecht University.
