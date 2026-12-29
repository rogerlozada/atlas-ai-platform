#!/usr/bin/env bash
set -euo pipefail

project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd -- "$project_root"

if ! command -v uv >/dev/null 2>&1; then
    uv_install_dir="$HOME/.local/bin"

    if [[ -x "$uv_install_dir/uv" ]]; then
        export PATH="$uv_install_dir:$PATH"
    elif [[ "$(uname -s)" == Darwin ]] && command -v brew >/dev/null 2>&1; then
        brew install uv
    else
        installer="$(mktemp)"
        trap 'rm -f -- "$installer"' EXIT
        curl --fail --silent --show-error --location \
            --output "$installer" https://astral.sh/uv/install.sh
        UV_INSTALL_DIR="$uv_install_dir" UV_NO_MODIFY_PATH=1 sh "$installer"
        export PATH="$uv_install_dir:$PATH"
        printf 'To use uv in another shell, add %s to your PATH.\n' "$uv_install_dir"
    fi
fi

uv --version

if [[ -f pyproject.toml ]]; then
    if [[ -f uv.lock ]]; then
        uv sync --locked
    else
        uv sync
    fi
    printf 'Atlas development environment is ready.\n'
else
    if ! uv python find 3.14 >/dev/null; then
        uv python install 3.14
    fi
    printf 'Python 3.14 is available. After adding pyproject.toml, run this script again to sync dependencies.\n'
fi
