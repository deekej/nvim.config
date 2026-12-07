#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = []
# ///
"""Install and verify external dependencies for this Neovim configuration on Fedora."""

from __future__ import annotations

import argparse
import gzip
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import urllib.error
import urllib.request
from pathlib import Path

DNF_PACKAGES = [
    "neovim",
    "git",
    "curl",
    "gcc",
    "gcc-c++",
    "make",
    "ripgrep",
    "fd-find",
    "fzf",
    "lazygit",
    "tree-sitter-cli",
    "ruff",
    "yamllint",
    "rpmlint",
    "ShellCheck",
    "clang-tools-extra",
    "ansible-core",
    "ansible-lint",
    "wl-clipboard",
    "xclip",
    "nodejs-bash-language-server",
    "rust",
    "cargo",
    "pnpm",
]

PIP_TOOLS = [
    "basedpyright",
    "shfmt-py",
]

PNPM_PACKAGES = [
    "yaml-language-server",
    "bash-language-server",
    "@ansible/ansible-language-server",
    "vscode-langservers-extracted",
]

def run(cmd: list[str], dry_run: bool, check: bool = True) -> int:
    print(f"+ {' '.join(cmd)}")
    if dry_run:
        return 0
    result = subprocess.run(cmd, check=False)
    if check and result.returncode != 0:
        sys.exit(result.returncode)
    return result.returncode


def ensure_runtime_dirs(dry_run: bool) -> None:
    runtime_base = os.environ.get("XDG_RUNTIME_DIR") or f"/run/user/{os.getuid()}"
    base = Path(runtime_base) / "nvim"
    for sub in ("swap", "backup", "undo"):
        target = base / sub
        print(f"+ mkdir -p -m 0700 {target}")
        if not dry_run:
            target.mkdir(parents=True, exist_ok=True)
            target.chmod(0o700)


def taplo_has_lsp() -> bool:
    if not shutil.which("taplo"):
        return False
    res = subprocess.run(
        ["taplo", "lsp", "--help"],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=False,
    )
    return res.returncode == 0


def install_taplo_lsp(dry_run: bool) -> None:
    if taplo_has_lsp():
        print("= taplo (with LSP) already installed")
        return

    if not shutil.which("cargo") and not dry_run:
        print("WARNING: cargo not found; skipping taplo-cli install.", file=sys.stderr)
        return

    with tempfile.TemporaryDirectory(prefix="taplo-build-") as tmpdir:
        run(
            [
                "cargo",
                "install",
                "--features",
                "lsp",
                "--locked",
                "taplo-cli",
                "--root",
                tmpdir,
            ],
            dry_run,
        )
        built_bin = Path(tmpdir) / "bin" / "taplo"
        run(["sudo", "cp", str(built_bin), "/usr/local/bin/taplo"], dry_run)
        run(["sudo", "chmod", "755", "/usr/local/bin/taplo"], dry_run)

def main() -> None:
    parser = argparse.ArgumentParser(description="Install Neovim IDE dependencies.")
    parser.add_argument("--dry-run", action="store_true", help="Print commands without executing.")
    parser.add_argument("--skip-dnf", action="store_true", help="Skip sudo dnf install step.")
    args = parser.parse_args()

    ensure_runtime_dirs(args.dry_run)

    if not args.skip_dnf:
        if shutil.which("dnf"):
            run(["sudo", "dnf", "install", "-y", *DNF_PACKAGES], args.dry_run)
        else:
            print("WARNING: dnf not found; install system packages manually.", file=sys.stderr)

    if shutil.which("pip"):
        for tool in PIP_TOOLS:
            run(["sudo", "pip", "install", tool], args.dry_run)
    else:
        print("ERROR: uv is not installed.", file=sys.stderr)
        sys.exit(1)

    if shutil.which("pnpm"):
        run(["pnpm", "add", "-g", *PNPM_PACKAGES], args.dry_run)
    else:
        print("WARNING: pnpm not found; skipping Node-based LSP servers.", file=sys.stderr)

    install_taplo_lsp(args.dry_run)
    print("Done. Launch `nvim`, then run `:TSManager` and `:checkhealth`.")


if __name__ == "__main__":
    main()
