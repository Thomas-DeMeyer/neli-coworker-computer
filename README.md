# Neli coworker computer

The files that give each Neli coworker its own small Linux computer on the Mac:

- Neli's image (Debian with Chromium, Node, Python, sqlite3 and curl) as an OCI layout
- the Linux kernel (Kata Containers build, GPL-2.0)
- Apple Containerization's `vminit` image

The Neli app downloads them from this repository's Releases on first use and checks each file against a SHA-256 hash built into the app. This repository holds no Neli app code.

## Licences

The kernel is GPL-2.0. Its source and the exact version are named in each release. The other parts keep the licences of their upstream projects, listed in each release.
