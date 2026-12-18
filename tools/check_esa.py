"""Run with the English and French JSON files cached by tools/fetch.py."""

import json, re, hashlib, sys
from pathlib import Path

pins = json.loads(Path("docs/esa-20-2.json").read_text())
for lang, phrase, i in [
    ("en", "two eating periods", 1),
    ("fr", "deux pauses-repas", 2),
]:
    d = json.loads(Path(sys.argv[i]).read_text())
    (span,) = [
        x
        for x in re.sub("<[^>]+>", "", d["content"]).splitlines()
        if phrase in x and "20 (2)" in x
    ]
    if (
        d["dateFrom"] != pins[lang]["version"]
        or hashlib.sha256(" ".join(span.split()).encode()).hexdigest()
        != pins[lang]["sha256"]
    ):
        raise ValueError(lang + " source changed")
    print(lang, "20(2) matched")
