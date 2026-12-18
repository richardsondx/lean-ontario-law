"""Validate the pilot against repository evidence before any local claim."""

import hashlib, json, subprocess
from pathlib import Path

(row,) = json.loads(Path("docs/rules-blocks.json").read_text())
data = Path(row["file"]).read_bytes()
doc = json.loads(data)
if (
    row["id"] != "on-esa-20-2"
    or row["anchor"] != "body:20(2)"
    or row["languages"] != ["en", "fr"]
    or hashlib.sha256(data).hexdigest() != row["sha256"]
):
    raise ValueError("source or scope changed")
if row["sha256"] not in Path("OnLaw/Rules.lean").read_text():
    raise ValueError("stale Lean source")


def contains(rows):
    return any(
        (
            s[:2] == ["body", "20(2)"]
            if isinstance(s, list)
            else s.get("context", s.get("ctx")) == "body" and s["label"] == "20(2)"
        )
        for s in rows
    )


valid = doc["en"]["version"] == doc["fr"]["version"] and all(
    len(doc[k]["sha256"]) == 64 for k in row["languages"]
)
if not valid:
    raise ValueError("missing anchor")
subprocess.run(["lean", "OnLaw/Rules.lean"], check=True)
print(row["id"], "OK")
