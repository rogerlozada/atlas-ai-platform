# Contributing

Always create a new branch from the latest `main` before starting a feature or bug fix. Use a descriptive name such as `feature/add-search` or `fix/search-empty-state`.

## Set up the development environment

From the repository root, run:

```bash
make install
```

This runs `scripts/install.sh`, which installs `uv` if needed. Once `pyproject.toml` is present, it creates or updates `.venv` and installs the project dependencies using `uv.lock` when available. Before the project configuration is added, it prepares Python 3.14.

If `make` is unavailable, run `./scripts/install.sh` directly.

## Python coding conventions

Python application code lives under `src/atlas_ai_platform/`. Keep frontend code and its dependencies in a separate application directory.

- **Naming.** Use `snake_case` for modules, functions, and variables, such as `document_ingestion.py`, `split_document`, and `document_id`. Use `PascalCase` for classes, such as `DocumentChunk`, and `UPPER_CASE` for constants, such as `MAX_CHUNK_SIZE`.
- **Indentation and imports.** Indent Python blocks with four spaces. At the top of the file, put standard library imports first, third-party imports next, and Atlas imports last. Separate the groups with blank lines.
- **Type hints.** Add parameter and return types to functions that other modules call. For example, a chunking function could have the signature `def split_document(text: str) -> list[str]:`.
- **Documentation.** Use a short docstring to explain a public function or class when readers need to understand its behavior. Describe details that matter to callers, such as what happens when a document has no text.
- **Component boundaries.** Keep HTTP, queue, and MCP handling in the API, worker, and MCP entry points. Keep reusable document and RAG logic in shared modules so it can be tested without starting a server or connecting to Kafka.

See [PEP 8](https://peps.python.org/pep-0008/) for more examples of Python style.

### Run lint locally

From the repository root, run `make lint` before committing your changes.

```bash
make lint
```

This runs the same Ruff lint and formatting checks as GitHub Actions.

## Create, commit, and push a branch

From a clean working tree, create a local branch from the latest `main` on `origin`.

```bash
git fetch origin
git switch --no-track -c feature/add-search origin/main
```

After making your changes, stage them and commit. Replace the example path with the files you changed.

```bash
git add -- path/to/changed-file
git commit -m "Add search"
```

Push the branch to `origin` and set its upstream so future pushes from this branch can use `git push`.

```bash
git push -u origin feature/add-search
```
