# Ports of VEL OS

One folder per program that runs on [VEL OS](../../../vel-os): a `recipe` that says where its source is and how it is built, and
the glue it needs. How to write one: `docs/DEVELOPMENT.md` in vel-os, "Add a port".

In vel-os this repository is the submodule `ports/`, and vel-os has the scripts that build it. Work on it there:

```sh
git clone --recurse-submodules https://github.com/lukasvelek/vel-os
cd vel-os
make PREBUILT=release           # the ports from the packages built here; those you change are built
```

## Files

- `VELOS`: the commit of vel-os these ports are built with here. It must be on GitHub.
- `key.pub`: the public key the packages are signed with.
- `.github/workflows/build.yml`: builds the ports, runs `make test` with them, and publishes them as the release
  `build-<commit>`. vel-os takes the one of the commit its submodule is at.

## Changing something

- **A port:** open a pull request here, merge it when its build has passed, wait for the build of `main`, then in vel-os check out that
  commit in `ports`, `git add ports` and commit.
- **Something in vel-os that ports are built from** (`user/wm.h`, the headers in `user/vui`, `tools/port.sh`, `tools/velos-cc`):
  push it to a branch of vel-os first, put its commit into `VELOS` here, then as above. Otherwise vel-os builds those ports
  itself, Qt and LLVM among them.

## Once

The key that signs the packages, in a checkout of vel-os:

```sh
openssl genpkey -algorithm ed25519 -out build/ports.key
sh ports/pubkey.sh build/ports.key > ports/key.pub
```

Commit `key.pub` here, and put the text of `build/ports.key` into this repository's secret `PORTS_KEY` (Settings, Secrets and
variables, Actions). Whoever has it can put programs into VEL OS's builds.
