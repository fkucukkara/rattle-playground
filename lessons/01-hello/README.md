# Lesson 1: Hello World and basic syntax

Status: not yet built or run. The expected output below was derived from the code.

## Concept

This lesson uses Rattle's **Rust dialect** (`#![dialect(Rust)]`). In it, integer overflow and bad indexes
panic, as in a C# `checked` context, so you need no proofs. The build still proves the program is
memory safe. That proof says only "safe": the program may still panic, loop forever or print the wrong thing.

New in [src/main.rt](src/main.rt): `fn`, `let` / `let mut`, `println!`, `if` as an expression, `while` and `for`.

## Run

From the repository root, inside the toolchain container (see the [README](../../README.md#set-up)):

```sh
bazel build //lessons/01-hello:hello   # compiles and verifies
bazel-bin/lessons/01-hello/hello       # runs
```

Expected output ([expected_output.txt](expected_output.txt)):

```text
Hello, World!
Hello, C# developer!
count = 0
count = 1
count = 2
sum of 1 to 10 = 55
10 is even
```

## The C# comparison

| Rattle | C# |
| --- | --- |
| `fn main()` | `static void Main()` |
| `let x = 5;` (immutable) | `var x = 5;` (mutable by default) |
| `let mut x = 5;` | `var x = 5;` and then assigning to it |
| `println!("{name}")` | `Console.WriteLine($"{name}")` |
| `if c { a } else { b }` is a value | `c ? a : b` |
| last expression without `;` is returned | `return` |
| `&str` / `String` | `string` (two types: borrowed and owned) |
| `0..n` | `Enumerable.Range(0, n)` |
| no exceptions; a panic aborts the process | exceptions |

## Exercise

Write `max_of_three` in [exercise/](exercise/EXERCISE.md). The solution is in [solutions/01-hello](../../solutions/01-hello/src/main.rt).
