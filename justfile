set shell := ["bash", "-euo", "pipefail", "-c"]

cargo := require("cargo")

# Show available commands
default:
    @just --list

# Build the program
build:
    cargo build

# Run the program
run:
    cargo run

# Run all code checks (formatting + clippy)
full-check:
    cargo fmt --all --check
    cargo clippy -- --deny warnings
alias fc := full-check

# Auto-format code
full-write:
    cargo fmt --all
alias fw := full-write

# Run tests
test:
    cargo test
