import sys
from pathlib import Path

name = sys.argv[1] if len(sys.argv) > 1 else "project"
root = Path(name)

for folder in ["src", "tests", "docs"]:
    (root / folder).mkdir(parents=True, exist_ok=True)

(root / "README.md").write_text(f"# {name}\n", encoding="utf-8")
print(f"Structure created: {root.resolve()}")
