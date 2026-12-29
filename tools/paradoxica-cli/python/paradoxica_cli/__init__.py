from importlib.metadata import version
from importlib.resources import files
import sys


def main():
    if len(sys.argv) > 2:
        print("Usage: paradoxica-cli [tool]", file=sys.stderr)
        return 2
    print("paradoxica-cli", version("paradoxica-cli"))
    name = sys.argv[1] if len(sys.argv) > 1 else ""
    if name in ("--version", "-V"):
        return 0
    if name in ("--help", "-h"):
        print("Usage: paradoxica-cli [tool]")
        return 0
    rows = files(__package__).joinpath("tools.txt").read_text().splitlines()
    matches = [row for row in rows if not name or name in row.split()[:2]]
    if not matches:
        return 2
    print(*matches, sep="\n")
