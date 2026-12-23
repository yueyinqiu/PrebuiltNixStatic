# PrebuiltNixStatic

Prebuilt static Nix binaries, built from [`nixpkgs#nixStatic`](https://github.com/NixOS/nixpkgs) and published as GitHub Releases.

The binary is fully statically linked (musl): no dependencies, no installation, and **no Nix needed on the target machine**. Each release provides both a raw binary and a tarball (containing exactly one file: `bin/nix`), each with its own sha256 checksum file.

## Download

Stable links — they always point to the newest release:

| Architecture | Raw binary | Tarball |
|---|---|---|
| x86_64-linux | <https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download/nix-static-x86_64-linux> | <https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download/nix-static-x86_64-linux.tar.gz> |
| aarch64-linux | <https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download/nix-static-aarch64-linux> | <https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download/nix-static-aarch64-linux.tar.gz> |

Prefer the raw binary? Use the link without `.tar.gz`, then `chmod +x` it (GitHub release downloads don't carry the executable bit).

Or use the helper script:

```sh
curl -L https://raw.githubusercontent.com/yueyinqiu/PrebuiltNixStatic/main/scripts/fetch-static-nix.sh | bash
```

Manual download + verify:

```sh
curl -LO https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download/nix-static-x86_64-linux.tar.gz
curl -LO https://github.com/yueyinqiu/PrebuiltNixStatic/releases/latest/download/nix-static-x86_64-linux.tar.gz.sha256
sha256sum -c nix-static-x86_64-linux.tar.gz.sha256
tar xzf nix-static-x86_64-linux.tar.gz
./bin/nix --version
```

## What is this for?

A drop-in static `nix` binary for machines that don't have (or can't have) Nix installed: containers, minimal/base images, bootstrap and air-gapped environments.

**Note:** this provides the *binary*. If you want a fully automated, rootless, portable Nix *environment* (with its own store, `nix-shell`/`nix-run` etc. working out of the box), see [DavHau/nix-portable](https://github.com/DavHau/nix-portable), which wraps a similar idea.

## How releases work

Releases are fully automatic — there are no tags to push — and **immutable**: once published, CI never deletes or overwrites them.

- **Weekly (cron)**: CI resolves the current head of `nixos-unstable` to a pinned commit and builds `nixStatic` for x86_64/aarch64 from exactly that commit. A release is created only if the binaries (identified by their sha256 sums) have not been published before; each release is tagged with the nixpkgs commit it was built from. If the artifacts are unchanged, nothing happens — unrelated nixpkgs commits never trigger a release.
- **Manually**: *Actions → release → Run workflow*. Re-running is always safe.

To change which nixpkgs gets tracked (e.g., a stable branch instead of `nixos-unstable`), update the `nixos-unstable` reference in the `resolve` job of `.github/workflows/release.yml`, commit, and trigger a run.

## License

MIT — see [LICENSE](LICENSE). The binaries themselves are builds of Nix (LGPL-2.1-or-later) from nixpkgs.