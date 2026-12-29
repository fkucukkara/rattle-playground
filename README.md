# Rattle playground: four lessons for C# developers

Rattle is an experimental language from Anthropic. It looks like Rust, but the compiler also checks
mathematical promises (contracts) about your code, and the build fails if it can't prove them.
These lessons teach it to people who know C# and have not used Rust or formal verification.

| # | Lesson | You learn |
| --- | --- | --- |
| 1 | [Hello World](lessons/01-hello/README.md) | Basic syntax, `println!`, `let`, `if`, loops |
| 2 | [Ownership and borrowing](lessons/02-ownership/README.md) | Move, `&`, `&mut`, linear types |
| 3 | [Contracts](lessons/03-contracts/README.md) | `requires`, `ensures`, how the build proves them |
| 4 | [Capstone: a bounds-checked stack](lessons/04-stack/README.md) | Invariants, models, verified operations |

Do them in order. Each lesson builds and runs on its own, has one exercise
(`lessons/NN-*/exercise`) and a solution (`solutions/NN-*`).

## Status

Nothing in this repository has been built or run yet. The code was written from the Rattle
documentation only, and the "expected output" files were derived from reading the code, not from
a run. Lessons 3 and 4 carry handwritten proofs and default tactics that will probably need
adjusting when the compiler first reports an open goal. See [Verifying](#verifying).

## Limitations

- **Research preview.** Rattle is not maintained, accepts no contributions, and is not security audited.
- **Not for production.** Its authors list known holes in the compiler and the proof checker
  ([threat model](https://github.com/anthropics/rattle/blob/3237c1496bb7566637d2bacf51c67d8c984d4e56/rattle/docs/THREAT_MODEL.md)).
- **x86-64 Linux only** (with AVX2). On Windows use Docker (WSL 2); on Apple silicon it won't run.
- **Needs a prebuilt compiler.** Rattle has no releases. It is built from source once, which takes 4-6 hours
  and 32 GiB of RAM, so this repo uses a ready-made container image. See [docs/TOOLCHAIN.md](docs/TOOLCHAIN.md).
- **Pinned version:** Rattle commit `3237c1496bb7566637d2bacf51c67d8c984d4e56` (also in [RATTLE_COMMIT](RATTLE_COMMIT)).

## Set up

You need the toolchain image `rattle-toolchain:3237c14`. Someone on your team builds it once
([docs/TOOLCHAIN.md](docs/TOOLCHAIN.md)); everyone else just pulls it.

### Docker on Windows or Linux

1. Check the image exists: `docker image ls rattle-toolchain`. If not, pull or build it ([docs/TOOLCHAIN.md](docs/TOOLCHAIN.md)).
2. From the repository root, start a shell in the container.

   PowerShell:

   ```powershell
   docker run --rm -it -v "${PWD}:/work" -v rattle-bazel-cache:/root/.cache/bazel rattle-toolchain:3237c14 bash
   ```

   bash:

   ```sh
   docker run --rm -it -v "$PWD:/work" -v rattle-bazel-cache:/root/.cache/bazel rattle-toolchain:3237c14 bash
   ```

3. In that shell, run the commands under [Run a lesson](#run-a-lesson). Type `exit` to leave.

The named volume keeps Bazel's cache, so only the first build is slow: it checks Rattle's standard library,
about 5 minutes on 12 cores. Edit files on the host as usual; the container sees them through `/work`.

## Run a lesson

Inside the container, from the repository root:

```sh
bazel build //lessons/01-hello:hello     # compiles and verifies
bazel-bin/lessons/01-hello/hello         # runs the program
```

A build that passes prints nothing about proofs. If a proof fails, the build fails and prints the open goal.
The other lessons use the same two steps; each lesson's README has its exact commands.

## Verifying

```sh
bash scripts/verify-all.sh
```

This builds every lesson and solution, runs each binary and compares it with its `expected_output.txt`, then
checks that each `broken/` example is rejected. CI runs the same script
([.github/workflows/ci.yml](.github/workflows/ci.yml)); set the repository variable `TOOLCHAIN_IMAGE` first.

## Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| `exec format error` or illegal instruction | Not an x86-64 host with AVX2 |
| Build killed or out of memory | Give Docker more memory; the first build needs several GiB |
| `The path ... /opt/rattle/rattle does not exist` | You are not inside the toolchain image |
| First build takes minutes | Normal: Rattle's library is checked once, then cached in the volume |
| A build fails with an "open goal" | A contract isn't proved. Read the goal and the facts it prints; never weaken the contract to pass |

## License

Apache License 2.0, see [LICENSE](LICENSE). Adapted Rattle material is listed in [NOTICE](NOTICE).
