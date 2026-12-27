# Lesson 3: Contracts with `requires` and `ensures`

Status: not yet built or run. The handwritten proof of `max` and the default tactic have not been checked,
and the broken example's error has not been recorded.

## Concept

This lesson uses **plain Rattle**. A function can carry two kinds of promise:

- `requires { P }`: what every caller must prove before calling. Nothing checks it at run time.
- `ensures { Q }`: what is true when the function returns.

Both are written in AnTT, a proof language, between braces. They never run. `result` is the return value,
`≡` is equality, and `specs.larger` is a definition from [specs/Lib.antt](specs/Lib.antt).

The build turns every contract into goals and a tactic tries to prove them, using your `proofs/` folder.
In plain Rattle `a - b`, `a + b` and `a[i]` also create goals ("does not overflow", "in bounds"); that is why
`safe_sub` needs `requires { b ≤ a }`.

Folders: [src/main.rt](src/main.rt) (code and contracts), [specs/](specs/Lib.antt) (definitions contracts use),
[proofs/](proofs/Lib.antt) (proofs). Printing is IO, so `main` is `#[unconfined]` and carries no contract.

## Run

```sh
bazel build //lessons/03-contracts:contracts   # fails unless every proof checks
bazel-bin/lessons/03-contracts/contracts
```

Expected output ([expected_output.txt](expected_output.txt)):

```text
max(3, 9) = 9
10 - 3 = 7
```

## The C# comparison

| Rattle | C# |
| --- | --- |
| `requires { b ≤ a }` | `Contract.Requires(b <= a)` (Code Contracts), or a guard that throws |
| `ensures { ... }` | `Contract.Ensures(...)` |
| proved at build time, no run-time cost | checked at run time, or not at all |
| the call fails to build if you can't show `b ≤ a` | the call throws `ArgumentException` |

## A deliberately broken contract

[broken/src/main.rt](broken/src/main.rt) has a `max` whose body is really `min`:

```rust
#[total]
pub fn max(x: u8, y: u8) -> u8
    ensures { result ≡ specs.larger x y }
{
    if x < y { x } else { y }
}
```

```sh
bazel build //lessons/03-contracts/broken:contracts_broken
```

This must fail. Error output: **not recorded yet.** Capture it with
`bazel build //lessons/03-contracts/broken:contracts_broken 2>&1 | tee lessons/03-contracts/broken/actual_error.txt`,
paste the relevant part here, and put one distinctive line from it in `broken/expected_error.txt` so
`scripts/check-broken.sh` can check for it. Don't fix the build by weakening the `ensures`; fix the body.

## Exercise

Make `double` verify in [exercise/](exercise/EXERCISE.md). The solution is in [solutions/03-contracts](../../solutions/03-contracts/src/main.rt).
