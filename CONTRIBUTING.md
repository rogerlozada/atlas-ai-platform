# Contributing

Always create a new branch from the latest `main` before starting a feature or bug fix. Use a descriptive name such as `feature/add-search` or `fix/search-empty-state`.

## Set up the development environment

From the repository root, run:

```bash
make install
```

This runs `scripts/install.sh`, which installs `uv` if needed. Once `pyproject.toml` is present, it creates or updates `.venv` and installs the project dependencies using `uv.lock` when available. Before the project configuration is added, it prepares Python 3.14.

If `make` is unavailable, run `./scripts/install.sh` directly.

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
