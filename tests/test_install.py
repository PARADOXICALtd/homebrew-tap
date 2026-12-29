"""Verify the offline installer in a temporary home, including failure paths."""
from pathlib import Path
import json
import os
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class Installer(unittest.TestCase):
    def setUp(self):
        sandbox = tempfile.TemporaryDirectory(prefix="install tests ")
        self.addCleanup(sandbox.cleanup)
        self.home = Path(sandbox.name)
        self.bin = self.home / ".local/bin"
        self.script = (ROOT / "install.sh").read_bytes()

    def install(self, *args, success=True, content=None):
        result = subprocess.run(
            ["sh", "-s", "--", *args], input=self.script if content is None else content,
            capture_output=True, env={"HOME": str(self.home), "PATH": "/usr/bin:/bin"}
        )
        self.assertEqual(result.returncode == 0, success, result.stderr)
        return result.stdout

    def test_every_command(self):
        for src in sorted(ROOT.glob("tools/*/tool.json")):
            name = src.parent.name
            spec = json.loads(src.read_text())
            dest = self.bin / spec["command"]
            self.install(name)
            self.assertEqual(dest.read_bytes(), (ROOT / "cmd" / ("brew-" + name)).read_bytes())
            self.assertIn(b"already installed", self.install(name))
            version = subprocess.check_output([dest, "--version"]).splitlines()[0]
            self.assertEqual(version.decode(), name + " " + spec["version"])
        self.assertFalse((self.bin / "pax").exists())

    def test_conflict(self):
        self.bin.mkdir(parents=True)
        dest = self.bin / "dox"
        dest.write_text("unrelated")
        self.install("dox", success=False)
        self.assertEqual(dest.read_text(), "unrelated")
        (self.bin / "paxdox").symlink_to(dest)
        self.install("paxdox", success=False)
        self.assertEqual(dest.read_text(), "unrelated")

    def test_bad_input(self):
        self.install("../any", success=False)
        self.install("dox", "extra", success=False)
        self.install("dox", content=self.script.replace(b"dox 0.0.1", b"dox 1.2.3"), success=False)
        self.assertFalse((self.bin / "dox").exists())
        self.install("dox", content=self.script[:len(self.script)//2], success=False)
        self.assertFalse((self.bin / "dox").exists())


if __name__ == "__main__":
    unittest.main()
