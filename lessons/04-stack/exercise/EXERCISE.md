# Exercise 4: give `is_empty` a contract

The starter builds, but `is_empty` promises nothing, so a caller learns nothing from it.
Add an `ensures` to `is_empty` that ties its result to `length self.now`.
Do not change the body.

```sh
bazel build //lessons/04-stack/exercise:stack_exercise
bazel-bin/lessons/04-stack/exercise/stack_exercise
```

Expected output (before and after your change):

```text
empty = true
size = 0
```

Hint: a `bool` is a `Bool` in contracts, not a proposition. Compare it with `eqb`, as `len` compares with `length`.
Rattle's own `Vec::is_empty` has the same shape. The solution is in `solutions/04-stack`.
