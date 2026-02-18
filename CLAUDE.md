# Development Instructions

## Project Structure

- `src/main.rs` - Application entry point
- `Cargo.toml` - Dependencies and package configuration
- `justfile` - Task runner commands (requires [just](https://github.com/casey/just))
- `rustfmt.toml` - Code formatting configuration (120 char line width)
- `rust-toolchain.toml` - Pins the Rust stable toolchain

## Commands

Run `just --list` to see all available commands.

- `just full-check` (or `just fc`) - Check formatting and run clippy lints. **Run this after every code change.**
- `just full-write` (or `just fw`) - Auto-format code. Run this to fix formatting errors.
- `just test` - Run the test suite.
- `just build` - Build the project.
- `just run` - Run the program.

If `just` is not available, the equivalent cargo commands are:
- `cargo fmt --all --check` + `cargo clippy -- --deny warnings` (for full-check)
- `cargo fmt --all` (for full-write)
- `cargo test`, `cargo build`, `cargo run`

## Workflow

1. Make code changes.
2. Run `just full-check` to verify formatting and lint cleanliness.
3. If there are formatting errors, run `just full-write` to auto-fix them.
4. If there are clippy warnings, fix them manually.
5. Run `just test` to verify tests pass.

## Style

- Max line width: 120 characters
- Indentation: 4 spaces
- Clippy warnings are treated as errors
- All code must pass `cargo fmt --check` before committing
