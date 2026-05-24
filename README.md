# Monte Carlo calculation of pi with parallel threads

## Task

The program calculates an approximation of pi using the Monte Carlo method for different values of `N` and different numbers of parallel threads `M`.

Required values of `N`:

```text
1_000_000
10_000_000
100_000_000
1_000_000_000
10_000_000_000
100_000_000_000
```

Required values of `M`:

```text
1
2
4
8
16
32
64
128
```

For each combination of `N` and `M`, the program runs a separate calculation and writes execution time in seconds to:

```text
results/pi_monte_carlo_parallel_results.csv
```

The CSV file has `N` values vertically and `M` values horizontally.

## Project structure

```text
.
├── Makefile
├── README.md
├── results
│   └── pi_monte_carlo_parallel_results.csv
└── src
    └── main.cpp
```

## Build

```bash
make
```

## Full run

```bash
make run
```

This command runs all required combinations of `N` and `M` and overwrites the result file:

```text
results/pi_monte_carlo_parallel_results.csv
```

The full run can take a long time, especially for `10_000_000_000` and `100_000_000_000` points.

## Quick test

```bash
make quick
```

This command runs a smaller check only for `N = 1_000_000` and writes the result to:

```text
results/pi_monte_carlo_parallel_quick.csv
```

## Notes about batch distribution

The number of points is split between threads as evenly as possible. If `N` is not divisible by `M`, the remainder is distributed between the first threads, so the difference between thread batches is no more than one point. This keeps the total number of processed points exactly equal to `N`.

## Git commands used

```bash
git init
git add .
git commit -m "Add parallel Monte Carlo pi calculation"
```
