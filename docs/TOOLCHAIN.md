# The toolchain image

Rattle has no prebuilt releases, so its compiler is built from source into a container image. Do this once;
everyone else pulls the image.

## Requirements for the build

- x86-64 Linux host with AVX2, 12+ cores, 32 GiB of RAM and about 100 GB of disk
- Docker, and network access
- 4-6 hours

## Build and use it locally

```sh
docker build --build-arg RATTLE_COMMIT="$(cat RATTLE_COMMIT)" -t rattle-toolchain:3237c14 toolchain
```

The [Dockerfile](../toolchain/Dockerfile) follows "Building from source" in Rattle's README:
it checks out the pinned commit into `/opt/rattle` and runs `./bootstrap.sh`.
[MODULE.bazel](../MODULE.bazel) points at that path.

## Publish it for Codespaces and CI

Either push the local image:

```sh
docker tag rattle-toolchain:3237c14 ghcr.io/OWNER/rattle-toolchain:3237c14
docker push ghcr.io/OWNER/rattle-toolchain:3237c14
```

or run the manual `toolchain` workflow ([toolchain.yml](../.github/workflows/toolchain.yml)) on a large or
self-hosted runner: set the repository variable `RATTLE_BUILD_RUNNER` to its label. GitHub's free runners
(4 cores, 16 GB) can't do this build.

Then set the repository variable `TOOLCHAIN_IMAGE` to the image name, and replace `OWNER` in
[.devcontainer/devcontainer.json](../.devcontainer/devcontainer.json).

## Changing the Rattle version

Update `RATTLE_COMMIT`, rebuild the image under a new tag, and update the tag in the devcontainer, the README and
`TOOLCHAIN_IMAGE`. Re-run `bash scripts/verify-all.sh`: syntax and proof behaviour may differ between commits.
