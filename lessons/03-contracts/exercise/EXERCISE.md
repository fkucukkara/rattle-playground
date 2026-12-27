# Exercise 3: make `double` verify

The starter does not build: the build reports an open goal for `x * 2`.
Edit `src/main.rt` and add a `requires` that rules out overflow, and an `ensures` that says what `double` returns.

```sh
bazel build //lessons/03-contracts/exercise:contracts_exercise
bazel-bin/lessons/03-contracts/exercise/contracts_exercise
```

Expected output when you are done:

```text
double(21) = 42
```

Rules: do not remove `#[total]`, and do not make the contract weaker than "the result is `x * 2`".
The solution is in `solutions/03-contracts`.
