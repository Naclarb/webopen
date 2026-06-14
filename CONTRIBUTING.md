# Contributing

Thanks for your interest!

## Quick start

1. Fork the repo
2. Create a branch: `git checkout -b feature/xxx`
3. Make your changes
4. Run `make test` — ensure all tests pass
5. Submit a PR

## Scripts

- `bin/webopen` — bash CLI (edit directly)
- `bin/webopen-tui` — Python Textual TUI (edit directly)

## Tests

Tests use [bats-core](https://github.com/bats-core/bats-core).

```bash
make test
```

Add new test cases in `tests/test_webopen.bats`.
