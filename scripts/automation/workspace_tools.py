#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import subprocess
import sys
from dataclasses import asdict, dataclass
from pathlib import Path


ACTIVE_DIRS = ("docs", "novels", "scripts", "self-improving-agent")
ROOT_ALLOWED_FILES = {"README.md", "DIRECTORY_STRUCTURE.md", "START_HERE.md"}


@dataclass
class AuditReport:
    root: str
    root_loose_files: list[str]
    missing_indexes: list[str]
    active_indexes: list[str]


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="工作区巡检辅助工具")
    subparsers = parser.add_subparsers(dest="command", required=True)

    for name in ("audit", "today"):
        subparser = subparsers.add_parser(name)
        subparser.add_argument("--root", default=".", help="工作区根目录")
        subparser.add_argument("--format", choices=("text", "json"), default="text")

    return parser.parse_args()


def get_root_loose_files(root: Path) -> list[str]:
    files = []
    for path in root.iterdir():
        if path.is_file() and not path.name.startswith(".") and path.name not in ROOT_ALLOWED_FILES:
            files.append(path.name)
    return sorted(files)


def get_active_indexes(root: Path) -> list[str]:
    indexes = []
    for directory in ACTIVE_DIRS:
        for candidate in ("INDEX.md", "README.md"):
            path = root / directory / candidate
            if path.exists():
                indexes.append(path.relative_to(root).as_posix())
                break
    return indexes


def get_missing_indexes(root: Path) -> list[str]:
    missing = []
    for directory in ACTIVE_DIRS:
        if not any((root / directory / candidate).exists() for candidate in ("INDEX.md", "README.md")):
            missing.append(directory)
    return missing


def get_recent_files(root: Path, limit: int = 8) -> list[str]:
    candidates = []
    for directory in ACTIVE_DIRS:
        base = root / directory
        if not base.exists():
            continue
        for path in base.rglob("*"):
            if path.is_file():
                candidates.append(path)

    recent = sorted(candidates, key=lambda path: path.stat().st_mtime, reverse=True)
    return [path.relative_to(root).as_posix() for path in recent[:limit]]


def get_git_status(root: Path) -> list[str]:
    result = subprocess.run(
        ["git", "-C", str(root), "status", "--short"],
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        return [f"git status 不可用：{result.stderr.strip() or result.stdout.strip()}"]
    return [line for line in result.stdout.splitlines() if line.strip()]


def make_audit_report(root: Path) -> AuditReport:
    return AuditReport(
        root=str(root.resolve()),
        root_loose_files=get_root_loose_files(root),
        missing_indexes=get_missing_indexes(root),
        active_indexes=get_active_indexes(root),
    )


def emit(report: dict[str, object], output_format: str) -> None:
    if output_format == "json":
        print(json.dumps(report, indent=2))
        return

    for key, value in report.items():
        print(f"{key}:")
        if isinstance(value, list):
            if value:
                for item in value:
                    print(f"  - {item}")
            else:
                print("  - 无")
        else:
            print(f"  {value}")


def run_audit(root: Path, output_format: str) -> int:
    report = make_audit_report(root)
    payload = asdict(report)
    emit(payload, output_format)
    return 1 if report.root_loose_files or report.missing_indexes else 0


def run_today(root: Path, output_format: str) -> int:
    audit_report = make_audit_report(root)
    payload = {
        "root": str(root.resolve()),
        "git_status": get_git_status(root),
        "recent_files": get_recent_files(root),
        "active_indexes": audit_report.active_indexes,
        "root_loose_files": audit_report.root_loose_files,
    }
    emit(payload, output_format)
    return 0


def main() -> int:
    args = parse_args()
    root = Path(args.root).resolve()

    if args.command == "audit":
        return run_audit(root, args.format)
    if args.command == "today":
        return run_today(root, args.format)

    return 2


if __name__ == "__main__":
    sys.exit(main())
