# Neli coworker computer

The files that give each Neli coworker its own small Linux computer on the Mac:

- Neli's image (Debian with Chromium, Node, Python, sqlite3 and curl) as an OCI layout
- the Linux kernel (Kata Containers build, GPL-2.0)
- Apple Containerization's `vminit` image

The Neli app downloads them from this repository's Releases on first use and checks each file against a SHA-256 hash built into the app. This repository holds no Neli app code.

## Licences

The kernel is GPL-2.0. Its source and the exact version are named in each release. The other parts keep the licences of their upstream projects, listed in each release.

## Release 1

One archive, `neli-coworker-computer-1.tar` (SHA-256 `1329121f13892822599aa3a7d1271caa679ee2ae79dcb4e7d87ebef492db18aa`), holds:

- `vmlinux`: Linux 6.12.28 as built by Kata Containers 3.17.0 (`kata-static-3.17.0-arm64.tar.xz`, `vmlinux-6.12.28-153`)
- `vminit-layout/`: `ghcr.io/apple/containerization/vminit:0.57.0` saved as an OCI layout
- `image-layout/`: Neli's image from `Containerfile`, linux/arm64, as an OCI layout (bases: `debian:bookworm-slim@sha256:e67eeead736ff7bbe258ef088bff683635c561b1fcfefad0806c1df4ab49ce0e`, `node:22-bookworm-slim@sha256:be979e5523c76fa4d5ca4ebd3099078f220aa47ec39c48ad5b5df9314debd6eb`)

### Kernel source (GPL-2.0)

The same release carries the complete corresponding source of the kernel: `linux-6.12.28.tar.xz` (kernel.org), `kata-containers-3.17.0-source.tar.gz` (Kata's build scripts and the patches under `tools/packaging/kernel/patches/`) and `kernel-config-6.12.28-153`. Build it with Kata's `tools/packaging/kernel/build-kernel.sh` for arm64.

### Other parts

Debian packages keep their own licences; their sources are at snapshot.debian.org for the package versions in the image. Node.js is MIT licensed. Apple's Containerization and `vminit` are Apache-2.0.
