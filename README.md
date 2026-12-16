# Threadkeep

Keep one work assistant in an ordinary T3 Code thread. Chat in a separate Mac window, continue on iPhone and get current priorities without asking for a refresh. The plan also covers mentions, incoming reviews and a scheduled update to one chosen destination.

**Discovery only.** This repository contains a plan and a pinned Rust development shell. There is no running assistant, installer or connection to your T3 data.

- [Project map](docs/project-maps/assistant/map.md) · [First experiment](docs/project-maps/assistant/issues/03-phone-proof.md)
- [Interactive walkthrough](docs/project-maps/assistant/artifacts/flow.html) · Open the file locally in a browser. It uses fictional data and makes no requests.

## Development

Run `nix develop` or review the flake and run `direnv allow`. Run `nix flake check` to check formatting and local documentation links. The first Rust crate waits until we know what the companion needs to do.
