# ProcWarden tap

A [Homebrew](https://brew.sh) tap for
[ProcWarden](https://github.com/Aliixxx0/ProcWarden) — a memory warden for AI
coding sessions on macOS (ICS433 Operating Systems lab project, C++20).

## Install

```sh
brew tap Aliixxx0/procwarden
brew install procwarden
```

On recent Homebrew, third-party taps are "untrusted" by default; if `brew install`
refuses, trust the tap first (it is a one-time, local opt-in):

```sh
brew trust Aliixxx0/procwarden
```

Then, per project:

```sh
procwarden init --storage local
procwarden install          # needs graphify on PATH (see the caveat)
procwarden run -- <your-agent>
procwarden watch
```

`brew install` builds the `release` preset from source and puts the binaries on
your `PATH`. The formula tracks the `v*` git tags; `brew upgrade procwarden`
picks up new releases. For the unreleased head, `brew install procwarden --HEAD`.

## Prerequisite: graphify

`procwarden install` refuses to run until `graphify` is on `PATH` (the editor
panel reads `graphify-out/GRAPH_REPORT.md`). Everything else — the daemon, the
watch dashboard, cleanup, the simulator — runs without it.

## Note

There is no binary bottle: the formula compiles from the tagged source, so it
builds for whatever architecture your Mac is (Apple Silicon or Intel).
