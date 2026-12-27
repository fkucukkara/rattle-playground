# Lesson 2: Ownership and borrowing

Status: not yet built or run. The expected output below was derived from the code.

## Concept

Every value has one owner. There is no garbage collector: when the owner goes out of scope, the value is dropped.

- `fn f(x: T)` **moves** the value in. The caller can't use it afterwards.
- `&T` **borrows** it read-only. Any number of readers may exist.
- `&mut T` borrows it for writing. Only one writer may exist, and no readers at the same time.

[src/main.rt](src/main.rt) shows all three on an `Account`. A commented-out line shows a use after a move;
uncomment it and the build is rejected.

**What is different in Rattle.** In the Rust dialect, types can be dropped silently. In plain Rattle a type is
**linear** by default: it must be used up exactly once, and letting it go out of scope is a build error unless
the type has `#[derive(Drop)]`. [src/linear.rt](src/linear.rt) is plain Rattle (`#![dialect(Rattle)]`) and defines a `Ticket`
that you must call `redeem` on. Remove the `redeem` call in `main` and the build fails.

## Run

```sh
bazel build //lessons/02-ownership:ownership
bazel-bin/lessons/02-ownership/ownership
```

Expected output ([expected_output.txt](expected_output.txt)):

```text
Ines has 1000 cents
Ines has 1250 cents
closed with 1250 cents
redeemed ticket 7
```

## The C# comparison

| Rattle | C# |
| --- | --- |
| `&T` | passing a reference you promise not to modify (`in`, or a read-only interface) |
| `&mut T` | `ref`, but the compiler guarantees no one else can touch the value meanwhile |
| move | passing a reference, then the compiler forbids you from using your copy |
| drop at end of scope | deterministic `Dispose`, with no `using` needed |
| linear type | an `IDisposable` that the compiler forces you to dispose exactly once |

In C#, two variables can point at the same object and either can change it. Rust-style borrowing rules rule that out at build time.

## Exercise

Write `transfer` in [exercise/](exercise/EXERCISE.md). The solution is in [solutions/02-ownership](../../solutions/02-ownership/src/main.rt).
