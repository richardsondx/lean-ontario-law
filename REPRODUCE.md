# Reproduce this repo from the official source

Everything generated in this repo comes from one official
source. No law text or structure was typed by hand, except the
conversion code itself.

## Source

Ontario e-Laws, https://www.ontario.ca/laws, the official
source of consolidated Ontario law under the Legislation Act,
2006. The site is a web app backed by a public JSON API at
`https://www.ontario.ca/laws/api/v2/legislation`. The fetcher
uses exactly the endpoints the site itself uses:

- `GET /{lang}/browse-search?...&selection=current&result={statute|regulation}`
  enumerates the catalogue, page by page
- `GET /{lang}/doc-search/{alias}` returns one instrument's
  full consolidated text (classic e-Laws HTML inside JSON)
- `GET /en/currency-date` reports the consolidation currency
  date (November 27, 2026 for this build)

This repo was built from the fetch taken on Dec 8, 2026.

The King's Printer for Ontario holds copyright in Ontario
statutes and regulations. Under the Policy on copyright on
legal materials, the text may be reproduced without permission
and without charge, if the reproduction is accurate and
carries the acknowledgement "© King's Printer for Ontario"
with the year of first publication. This repo is not an
official version, and it holds structural data extracted from
e-Laws, not a reproduction of the official text.

## Steps

```sh
# 1. Fetch the corpus into src-data/ (not committed).
#    The API answers slowly (about 12 to 20 seconds per
#    document through a proxy); a full fetch of 5,529
#    documents takes hours. The fetcher is resumable: it
#    skips documents already cached.
python3 tools/fetch.py all

# 2. Parse the documents and generate Lean and results
python3 tools/generate.py all

# 3. Build and check everything (library, then every shard)
sh tools/build-all.sh
```

`src-data/` is not committed. The generated files it produces
are: `OnLaw/Index.lean`, `Gen/*.lean`, and everything under
`results/`.

One document is excluded, by the source, not by choice: the
French version of the Major-General Sir Isaac Brock Day Act,
2012 (alias loi/12m02) is listed in the catalogue, but the API
returns HTTP 404 for it. It lands in the generator's excluded
list in `results/counts.json`.

## Toolchain

Lean 4.23.0, Lake 5.0.0, core Lean only. No Mathlib.
Python 3 standard library only, for the fetcher, the
generator, and the precision sampler.
