from __future__ import annotations

import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
SCRIPT = ROOT / "scripts" / "automation" / "workspace_tools.py"


class WorkspaceToolsTests(unittest.TestCase):
    def test_audit_reports_root_files_and_missing_indexes(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            workspace = Path(tmpdir)
            (workspace / "README.md").write_text("# temp\n", encoding="utf-8")
            (workspace / "docs").mkdir()
            (workspace / "scripts").mkdir()
            (workspace / "loose.txt").write_text("x\n", encoding="utf-8")

            result = subprocess.run(
                [sys.executable, str(SCRIPT), "audit", "--root", str(workspace), "--format", "json"],
                capture_output=True,
                text=True,
                check=False,
            )

            self.assertNotEqual(result.returncode, 0)
            payload = json.loads(result.stdout)
            self.assertEqual(["loose.txt"], payload["root_loose_files"])
            self.assertIn("docs", payload["missing_indexes"])
            self.assertIn("scripts", payload["missing_indexes"])

    def test_today_reports_git_status_and_recent_files(self) -> None:
        result = subprocess.run(
            [sys.executable, str(SCRIPT), "today", "--root", str(ROOT), "--format", "json"],
            capture_output=True,
            text=True,
            check=False,
        )

        self.assertEqual(0, result.returncode, msg=result.stderr)
        payload = json.loads(result.stdout)
        self.assertIn("git_status", payload)
        self.assertIn("recent_files", payload)
        self.assertIn("active_indexes", payload)
        self.assertIsInstance(payload["recent_files"], list)


if __name__ == "__main__":
    unittest.main()
