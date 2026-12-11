set shell := ["bash", "-euo", "pipefail", "-c"]
set positional-arguments := true

export CARGO_TERM_COLOR := "auto"

# List available recipes
default:
    @{{quote(just_executable())}} --justfile {{quote(justfile())}} --list

# Validate justfile syntax without running builds
[group('quality')]
just-check:
    @{{quote(just_executable())}} --justfile {{quote(justfile())}} --summary >/dev/null
    @{{quote(just_executable())}} --justfile {{quote(justfile())}} --list >/dev/null

# One-time per clone: point git at tracked hooks under .githooks/
[group('setup')]
setup-hooks:
    git config core.hooksPath .githooks
    @chmod +x .githooks/pre-commit .githooks/commit-msg .githooks/prepare-commit-msg .githooks/pre-push
    @echo "hooks active: core.hooksPath=.githooks"
    @ls -1 .githooks/

# Format all workspace crates
[group('quality')]
fmt:
    cargo fmt --all

# Check formatting without modifying files
[group('quality')]
fmt-check:
    cargo fmt --all -- --check

# Type-check all workspace crates with all features
[group('quality')]
check:
    cargo check --all-features

# Run Clippy with all features and warnings denied
[group('quality')]
clippy:
    cargo clippy --all-features -- -D warnings

# Alias for clippy
[group('quality')]
lint: clippy

# Run workspace unit and integration tests with nextest
[group('test')]
test:
    cargo nextest run --workspace --no-fail-fast

# Run workspace doc tests
[group('test')]
test-doc:
    cargo test --doc --all-features

# Build workspace (debug)
[group('build')]
build-debug:
    cargo build --all-features

# Build release binary
[group('build')]
build:
    cargo build --release

# Run the truss CLI with arbitrary arguments
[group('dev')]
run *ARGS:
    cargo run --bin truss -- "$@"

# Secret / leak scans (gitleaks + ripsecrets). Requires both on PATH.
[group('security')]
secrets:
    #!/usr/bin/env bash
    set -euo pipefail
    if command -v gitleaks >/dev/null 2>&1; then
      gitleaks detect --source . --config .gitleaks.toml --redact --verbose --exit-code 1
    else
      echo "error: gitleaks not installed" >&2
      exit 1
    fi
    if command -v ripsecrets >/dev/null 2>&1; then
      ripsecrets --strict-ignore .
    else
      echo "error: ripsecrets not installed" >&2
      exit 1
    fi

# Run cargo-audit vulnerability check with warnings denied (matches secrets-scan workflow)
[group('security')]
audit:
    cargo audit --deny warnings

# Run cargo-deny license, advisory, ban, and source policy checks
[group('security')]
deny:
    cargo deny check

# Run trufflehog verified secret scan (matches secrets-scan workflow)
[group('security')]
trufflehog:
    trufflehog filesystem ./ --only-verified --exclude-paths=.trufflehog-exclude

# Regenerate README.md and docs/CLI.md from source of truth
[group('docs')]
docs:
    python3 scripts/update_docs.py

# Verify README.md and docs/CLI.md are up to date (fails if dirty)
[group('docs')]
docs-check:
    python3 scripts/update_docs.py
    git diff --exit-code README.md docs/CLI.md

# Run local validation gate (secrets, fmt-check, check, clippy, test)
[group('ci')]
validate: secrets fmt-check check clippy test

# Run full CI parity gate (fmt-check, check, clippy, test, docs-check, secrets, audit)
[group('ci')]
ci: fmt-check check clippy test docs-check secrets audit

