# Lesson 4: A bounds-checked stack

Status: not yet built or run. This is the riskiest lesson: the proofs may need extra lemmas or handwritten
answers, and the default tactic has not been tried. The broken example's error has not been recorded.

## Concept

A `Stack` of at most 4 `u32` values, backed by a `Vec`. [src/main.rt](src/main.rt) combines the earlier lessons and adds:

- **An invariant**: `ghost within: { length items ≤ 4 }`. A `ghost` field exists only in proofs. Every function that
  builds or changes a `Stack` must prove it, and every function that receives one may assume it.
- **A model**: `impl Model for Stack` says contracts see a `Stack` as the list of its items.
- **`self.old` / `self.new`**: the stack before and after a `&mut self` call.

Verified operations:

| Operation | What the contract says |
| --- | --- |
| `new()` | the result is the empty list |
| `len()` | the result is the length of the list |
| `try_push(v)` | if there is room: `Ok`, and `v` is appended; if full: `Err(v)` and nothing changes |
| `pop()` | `None` only if the stack was empty; `Some(top)` means `top` was removed from the end |

The bounds check (`< 4`) is real code, and the contract proves it matches the invariant. The `4` appears in
both the code and the contracts; changing one without the others breaks the build.

## Run

```sh
bazel build //lessons/04-stack:stack
bazel-bin/lessons/04-stack/stack
```

Expected output ([expected_output.txt](expected_output.txt)):

```text
pushed 10
pushed 20
pushed 30
pushed 40
size = 4
rejected 50: stack is full
popped 40
popped 30
popped 20
popped 10
stack is empty
```

## The C# comparison

| Rattle | C# |
| --- | --- |
| `Result<(), u32>` from `try_push` | `bool TryPush(int v)`, or throwing `InvalidOperationException` |
| `Option<u32>` from `pop` | `bool TryPop(out int v)` |
| invariant `length items ≤ 4` | a class invariant you hope every method keeps |
| model | the abstract state in a Dafny or Code Contracts spec |

## A deliberately broken contract

[broken/src/main.rt](broken/src/main.rt) has a `try_push` with the capacity check removed: a fifth push would break the
invariant and the "full" case of the contract.

```sh
bazel build //lessons/04-stack/broken:stack_broken
```

This must fail. Error output: **not recorded yet.** Capture and record it as described in
[lesson 3](../03-contracts/README.md#a-deliberately-broken-contract).

## Exercise

Give `is_empty` a contract in [exercise/](exercise/EXERCISE.md). The solution is in [solutions/04-stack](../../solutions/04-stack/src/main.rt).
