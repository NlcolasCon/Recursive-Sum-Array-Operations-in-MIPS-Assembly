# Recursive Sum & Array Operations in MIPS Assembly

A collection of **MIPS Assembly programs** developed as part of a low-level systems project.  
The main focus is implementing recursion and array operations directly in assembly, simulating functionality of equivalent C programs.

---

## Project Explanation

### 1. Recursive Sum (`recursiveSum.s`)
Implements a recursive function `rSum(A, n)` that:
- Returns the sum of an array `A` with `n` elements.
- Uses stack operations to preserve registers across recursive calls.
- Includes a `printTable` function to print array contents before printing the sum.

### 2. Array Memory Manipulation (q2.s)
Implements array indexing and manipulation using explicit memory addressing:
- Fills an array with values derived from arithmetic operations (A[i] = i + i).
- Demonstrates address calculations using shift/add operations.

## Repository Structure
MIPS-Recursive-Sum/
 ┣ src/
 ┃ ┣ recursiveSum.s
 ┃ ┗ q2.s
 ┣ 📄 LICENSE
 ┣ 📄 README.md

---

## Features
- Recursive function calls with stack management
- Printing arrays and results using syscalls
- Memory-indexing arithmetic in pure assembly
- Equivalent outputs to C reference code
- Runs directly in QtSPIM

---

## Usage
Assemble & Run in QtSPIM
- Open recursiveSum.s in QtSPIM.
- Load program into memory.
- Run the simulation.
- Example output:
11 22 33 44 55 66 77 88 99 110
The Sum of the Table is 605
- For q2.s, the program manipulates a memory table and exits silently.

## Technologies
- Language: MIPS Assembly
- Simulator: QtSPIM
- Techniques: recursion, array traversal, syscall I/O

## Author
- Developed by Nicolas Constantinou
- 2024
