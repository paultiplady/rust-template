# Rust Template

A minimal template for Rust projects with formatting, linting, and CI pre-configured.

## Getting Started

1. Create a new repository from this template.
2. Update `Cargo.toml` with your project name and details.
3. Replace `src/main.rs` with your code.

## Development

This project uses [just](https://github.com/casey/just) as a task runner. Run `just` to see available commands:

```
just full-check  # Check formatting + clippy lints
just full-write  # Auto-format code
just test        # Run tests
just build       # Build the project
just run         # Run the program
```

## CI

GitHub Actions runs formatting checks and tests on every push to `main` and on pull requests.

## License

This project is licensed under MIT.
