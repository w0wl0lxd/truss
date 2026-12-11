<!--
  GENERATED FILE - DO NOT EDIT DIRECTLY.
  Source: docs/README.template.md
  Regenerate with: just docs
-->

# truss

<!-- doc-gen: truss_description -->
Rust project scaffolder with template sync and local registries
<!-- /doc-gen: truss_description -->

Version:
<!-- doc-gen: truss_version -->
0.1.0
<!-- /doc-gen: truss_version -->
| Rust edition:
<!-- doc-gen: truss_edition -->
2024
<!-- /doc-gen: truss_edition -->
| Minimum rustc:
<!-- doc-gen: truss_rust_version -->
1.85.0
<!-- /doc-gen: truss_rust_version -->
| License:
<!-- doc-gen: truss_license -->
MIT
<!-- /doc-gen: truss_license -->

`truss` scaffolds Rust workspaces from reusable template packs, syncs existing
projects against their templates, merges upstream template updates, and manages
workspace members and shared dependencies. Packs render offline with
[MiniJinja](https://github.com/mitsuhiko/minijinja) and reject absolute paths,
`..` traversal, and symlinks.

## What it does

- Create a workspace from an embedded, local, Git, or marketplace pack with `truss new`.
- Sync template changes into an existing project with `truss sync`, skipping paths in `--protect` or `.truss/protect`.
- Merge upstream template changes against a base snapshot with 3-way merge (`truss update`).
- Check template drift (`truss check`) or workspace dependency drift (`truss check --deps`).
- Unify repeated member dependencies into `[workspace.dependencies]` (`truss unify`) and add or remove crates (`truss member`).
- Turn an existing project into a reusable pack (`truss extract`) and validate `truss-pack.json` manifests (`truss pack validate`).
- Share packs through a local or system registry (`truss registry`) or a marketplace index (`truss marketplace`).

## Quick start

Install from source (requires Rust 1.85.0 or newer):

```bash
cargo install --path crates/truss-cli
```

Create a workspace from the `default` pack:

```bash
truss new my-project --template default
cd my-project
cargo check
```

List available packs and check for template drift:

```bash
truss templates
truss check --path my-project --template default
```

## Workspace crates

<!-- doc-gen: crates_table -->
| Crate | Description |
|-------|-------------|
| `truss-core` | Core scaffolding library for truss |
| `truss-cli` | CLI for truss |
<!-- /doc-gen: crates_table -->

## Embedded template packs

<!-- doc-gen: embedded_packs -->
| Pack | Kind | Source |
|------|------|--------|
| `agent-rules` | embedded | (built-in) |
| `default` | embedded | (built-in) |
| `monorepo` | embedded | (built-in) |
| `spec-kit` | embedded | (built-in) |
<!-- /doc-gen: embedded_packs -->

## CLI reference

<!-- doc-gen: cli_summary -->
| Command | Description |
|---------|-------------|
| [`truss new`](docs/CLI.md#truss-new) | Create a new project from a template |
| [`truss sync`](docs/CLI.md#truss-sync) | Sync a project to a template |
| [`truss check`](docs/CLI.md#truss-check) | Check for drift against a template |
| [`truss update`](docs/CLI.md#truss-update) | Apply upstream template changes with a 3-way merge |
| [`truss extract`](docs/CLI.md#truss-extract) | Reverse-scaffold an existing project into a reusable pack |
| [`truss define`](docs/CLI.md#truss-define) | List variables expected by a template pack |
| [`truss templates`](docs/CLI.md#truss-templates) | List embedded and registry templates |
| [`truss types`](docs/CLI.md#truss-types) | List and inspect project-type presets |
| [`truss registry`](docs/CLI.md#truss-registry) | Manage the local template registry |
| [`truss member`](docs/CLI.md#truss-member) | Manage workspace members |
| [`truss pack`](docs/CLI.md#truss-pack) | Manage template packs |
| [`truss marketplace`](docs/CLI.md#truss-marketplace) | Browse and install templates from the marketplace |
| [`truss unify`](docs/CLI.md#truss-unify) | Unify workspace dependencies |

See [docs/CLI.md](docs/CLI.md) for the complete command reference.
<!-- /doc-gen: cli_summary -->

## Documentation

- [Architecture and data flow](docs/ARCHITECTURE.md)
- [Writing template packs](docs/TEMPLATES.md)
- [Using the template registry](docs/REGISTRY.md)
- [Full CLI reference](docs/CLI.md)
- [Contributing](CONTRIBUTING.md)

## Development

```bash
just setup-hooks # enable tracked git hooks under .githooks/
just validate    # secrets + fmt + check + clippy + test
just secrets     # gitleaks + ripsecrets
just docs        # regenerate README.md and docs/CLI.md
just docs-check  # verify README.md and docs/CLI.md match the generator
```

## License

<!-- doc-gen: truss_license -->
MIT
<!-- /doc-gen: truss_license -->
