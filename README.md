# Nix Flakes

Central repository of reusable [Nix](https://nixos.org/) flakes for reproductible development environments across multiple projects.

## Available Flakes

- **`go/`** - Go development environment with tools, linters, and debugger
- **`rust/`** - Rust development environment with cargo, rustfmt, and rust-analyzer

## Usage

Clone the repository:

```bash
git clone https://github.com/r0mdau/flakes.git ~/git/flakes
```

Used with [direnv](https://direnv.net/)

```bash
# cd into your-project
direnv allow
```

Add in your Go project's `.envrc`:

```bash
use flake ~/git/flakes/go
```

Or use directly:

```bash
nix develop github:r0mdau/flakes?dir=go
nix develop github:r0mdau/flakes?dir=rust
```
