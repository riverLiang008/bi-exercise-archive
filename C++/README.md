# C++ Exercises

## Directory structure

| Path                         | Contents                                              |
| ---------------------------- | ----------------------------------------------------- |
| [`exercises/`](./exercises) | C++ sources, tests, Makefile, and the exercise prompt |
| [`scripts/`](./scripts)     | Bash scripts for compiling and running Q1 and Q3      |
| [`results/`](./results)     | Timestamped test logs                                 |
| [`assets/`](./assets)       | Q2 handwritten draft and redrawn figure               |

## Q1 — Debugging Pearson Correlation

The original source is saved as [`pearson_problem_org.cpp`](./exercises/pearson_problem_org.cpp). The revised [`pearson_problem.cpp`](./exercises/pearson_problem.cpp) fixes the logic errors and marks the changes with inline comments.

I wrote [`run_pearson.sh`](./scripts/run_pearson.sh) to compile and run the program. It saves the compiler output, test output, and exit codes from each run in a timestamped TXT file under [`results/`](./results).

Run the script from the repository root in PowerShell using MSYS2 Bash.

```powershell
& 'C:\msys64\usr\bin\bash.exe' './C++/scripts/run_pearson.sh'
```

- [Before the fixes](./results/pearson_20261122_183921_qFBn49.txt) — compilation succeeded and an assertion failed.
- [After the fixes](./results/pearson_20261122_193452_g8dmtm.txt) — compilation succeeded and the tests passed.
- [Git diff](./results/pearson_problem.diff) — changes from the saved original to the revised source.

## Q2 — Code Comprehension

![Quickselect partition example, pivot choices, and expected scan-work derivation][q2-figure]

*Redrawn from the [handwritten draft](assets/draft-Q2.jpg). [Open the PNG][q2-figure].*

[q2-figure]: assets/q2-quickselect.png
- **`mad()`** takes **Θ(n²)** time and **Θ(n)** auxiliary space in the worst case. It computes two medians and fills a length-`n` deviation array. Repeatedly choosing an extreme pivot makes selection quadratic. The deviation array and the deepest recursion stack each require at most linear space.
- **`median()`** takes **Θ(n)** expected time for distinct values under uniformly random pivot selection. It calls Quickselect at most twice. A pivot in the middle half leaves at most three quarters of the current range, yielding a geometric sum of expected scan costs. All-equal inputs can still take quadratic time.

## Q3 — Fourth Most Frequent Integer

I wrote the following pseudocode before implementing the C++ solution.

```text
counts = empty map

for each value in the input array:
    if value exists in counts:
        counts[value] = counts[value] + 1
    else:
        counts[value] = 1

ranked = sort the map entries by count descending, then by value ascending
return the value in the fourth entry
```

[`fourth_most_frequent.cpp`](./exercises/fourth_most_frequent.cpp) counts each integer with `std::map`, then sorts the distinct values by decreasing frequency and increasing value. The program prints the fourth value. It reports an error if the input has fewer than four distinct integers.

Run the Q3 script from the repository root in PowerShell. It compiles the program and saves the unit test output to a timestamped TXT file in [`results/`](./results). The executable runs its tests when started without arguments. Pass integers to the executable to solve an input array.

```powershell
& 'C:\msys64\usr\bin\bash.exe' './C++/scripts/run_fourth_most_frequent.sh'
```

To run the exercise example with command-line arguments, compile and run the executable from the repository root.

```powershell
g++ -std=c++17 -o fourth_most_frequent.exe './C++/exercises/fourth_most_frequent.cpp'
.\fourth_most_frequent.exe 4 4 1 2 2 2 2 3 3 3 5 5 5 6 1 5 9
```

Expected output is `1`.
