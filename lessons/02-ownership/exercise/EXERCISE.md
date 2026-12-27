# Exercise 2: write `transfer`

Edit `src/main.rt` so that `transfer` moves `cents` from one account to the other.
Both parameters are `&mut`, so the function may change both accounts.

```sh
bazel build //lessons/02-ownership/exercise:ownership_exercise
bazel-bin/lessons/02-ownership/exercise/ownership_exercise
```

Expected output when you are done:

```text
Ines has 700
Tomas has 800
```

Stretch: change `transfer` to take `from: Account` by value. What does `main` have to change, and why?
The solution is in `solutions/02-ownership`.
