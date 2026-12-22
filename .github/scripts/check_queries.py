"""Выполняет запросы из queries/ и сверяет число строк с комментарием «-- Строк: N»."""
import re
import subprocess
import sys
from pathlib import Path

failed = 0
for path in sorted(Path("queries").glob("*.sql")):
    text = path.read_text(encoding="utf-8")
    checks = re.findall(r"^-- Строк: (\d+)\n(.*?;)$", text, re.S | re.M)
    if not checks or len(checks) != text.count(";"):
        print(f"::error file={path}::Не у каждого запроса указано число строк")
        failed += 1
    for expected, query in checks:
        result = subprocess.run(
            ["mysql", "--batch", "--skip-column-names", "public_home", "-e", query],
            capture_output=True, text=True,
        )
        actual = len(result.stdout.splitlines())
        title = " ".join(query.split())[:70]
        if result.returncode or actual != int(expected):
            print(f"::error file={path}::{title} | ожидалось {expected}, получено {actual} {result.stderr.strip()}")
            failed += 1
        else:
            print(f"OK {path.name}: {title} ({actual})")
sys.exit(1 if failed else 0)
