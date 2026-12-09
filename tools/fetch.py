#!/usr/bin/env python3
"""Fetcher: Ontario e-Laws official API -> local cache under src-data/.

The e-Laws website (ontario.ca/laws) is a web app backed by a public
JSON API at https://www.ontario.ca/laws/api/v2/legislation. This
script uses exactly the endpoints the site itself uses:

  GET /{lang}/browse-search?text=&page=N&pageSize=50&sort=AZ
      &selection=current&result={statute|regulation}
      Enumerates the current consolidated laws. The catalogue lives
      in aggregations.act.buckets[*].{statute,regulation}_hits.

  GET /{lang}/doc-search/{alias}
      Returns one consolidated instrument as JSON: title, chapter,
      actName, state, dateFrom, and `content`, the full text as
      e-Laws HTML (the same HTML e-Laws has published for decades,
      docSource names the original file, e.g. elaws/90h08_e.html).

  GET /en/currency-date
      The e-Laws currency date for the consolidation.

Usage:
  python3 tools/fetch.py enumerate   # write src-data/catalogue.json
  python3 tools/fetch.py docs        # fetch every doc JSON (resumable)
  python3 tools/fetch.py all

Fetched files are cached under src-data/docs/{lang}/{code}.json and
are NOT committed. src-data/manifest.json records what was fetched,
when, and the currency date reported by the API.
"""
import json, os, sys, time, urllib.request, urllib.error
from concurrent.futures import ThreadPoolExecutor

BASE = "https://www.ontario.ca/laws/api/v2/legislation"
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
        "AppleWebKit/537.36 Chrome/120.0 Safari/537.36",
      "Accept": "application/json"}
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
SRC = os.path.join(ROOT, "src-data")

def get(url, binary=False, tries=4):
    last = None
    for i in range(tries):
        try:
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=90) as r:
                data = r.read()
            return data if binary else json.loads(data.decode("utf-8"))
        except Exception as e:  # retry with backoff
            last = e
            time.sleep(2 * (i + 1))
    raise last

def enumerate_group(lang, result):
    out, page = [], 1
    while True:
        url = (f"{BASE}/{lang}/browse-search?text=&page={page}&pageSize=50"
               f"&sort=AZ&selection=current&result={result}")
        d = get(url)
        total = d["hits"]["total"]["value"]
        buckets = d["aggregations"]["act"]["buckets"]
        for b in buckets:
            node = b.get(result) or {}
            hits = node.get(result + "_hits", {}).get("hits", {}).get("hits", [])
            for h in hits:
                s = h["_source"]
                out.append({"alias": s["alias"].get("en") or s["alias"].get("fr"),
                            "title": s.get("title", {}).get(lang) or s.get("title", {}).get("en"),
                            "act": s.get("act", {}).get(lang) if s.get("act") else None,
                            "state": s.get("state", {}).get(lang),
                            "dateFrom": (s.get("dateFrom") or {}).get(lang)})
        print(f"{lang}/{result} page {page}: {len(out)}/{total}", file=sys.stderr)
        if len(out) >= total or not buckets:
            return out, total
        page += 1

def enumerate_all():
    cat = {}
    for lang in ("en", "fr"):
        for result in ("statute", "regulation"):
            items, total = enumerate_group(lang, result)
            cat[f"{lang}-{result}s"] = {"total": total, "items": items}
    os.makedirs(SRC, exist_ok=True)
    with open(os.path.join(SRC, "catalogue.json"), "w") as f:
        json.dump(cat, f, ensure_ascii=False, indent=1)
    print({k: v["total"] for k, v in cat.items()}, file=sys.stderr)
    return cat

def doc_path(lang, alias):
    code = alias.split("/", 1)[1]
    return os.path.join(SRC, "docs", lang, code + ".json"), code

def fetch_one(job):
    lang, alias = job
    path, code = doc_path(lang, alias)
    if os.path.exists(path) and os.path.getsize(path) > 200:
        return (lang, alias, "cached")
    try:
        d = get(f"{BASE}/{lang}/doc-search/{alias}")
        if "content" not in d:
            return (lang, alias, f"no-content: {str(d)[:120]}")
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as f:
            json.dump(d, f, ensure_ascii=False)
        return (lang, alias, "ok")
    except Exception as e:
        return (lang, alias, f"error: {e}")

def fetch_docs(workers=4):
    with open(os.path.join(SRC, "catalogue.json")) as f:
        cat = json.load(f)
    jobs = []
    for gname, g in cat.items():
        lang = gname.split("-")[0]
        for it in g["items"]:
            jobs.append((lang, it["alias"]))
    jobs = sorted(set(jobs))
    print(f"{len(jobs)} documents to fetch", file=sys.stderr)
    bad = []
    done = 0
    with ThreadPoolExecutor(max_workers=workers) as ex:
        for lang, alias, status in ex.map(fetch_one, jobs):
            done += 1
            if status not in ("ok", "cached"):
                bad.append([lang, alias, status])
                print(f"BAD {lang} {alias}: {status}", file=sys.stderr)
            if done % 250 == 0:
                print(f"{done}/{len(jobs)} done, {len(bad)} bad", file=sys.stderr)
    currency = get(f"{BASE}/en/currency-date", binary=True).decode().strip()
    manifest = {"source": BASE, "currencyDate": currency,
                "fetched": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
                "documents": len(jobs), "failures": bad}
    with open(os.path.join(SRC, "manifest.json"), "w") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=1)
    print(f"done: {len(jobs) - len(bad)} ok, {len(bad)} bad, currency {currency}",
          file=sys.stderr)
    return manifest

if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else "all"
    if mode in ("enumerate", "all"):
        enumerate_all()
    if mode in ("docs", "all"):
        fetch_docs(workers=int(sys.argv[2]) if len(sys.argv) > 2 else 4)
