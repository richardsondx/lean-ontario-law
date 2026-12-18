"""Local agent CLI. Use the loopback server to serialize claims and merges."""

import json, sys, urllib.request, urllib.error, os


def call(action, name="", answer="", layer="rules"):
    origin = "http://127.0.0.1:" + os.getenv("PORT", "4178")
    data = json.dumps(
        dict(action=action, name=name, answer=answer, layer=layer, id="on-esa-20-2")
    ).encode()
    req = urllib.request.Request(
        origin + "/api/blocks",
        data,
        {"Origin": origin, "Content-Type": "application/json"},
    )
    try:
        return json.load(urllib.request.urlopen(req, timeout=45))
    except urllib.error.HTTPError as e:
        raise SystemExit(e.read().decode())


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(
            "contribute.py read | claim|submit|judge|merge|release ALIAS [ANSWER] [rules|logic|meaning]"
        )
    print(json.dumps(call(*sys.argv[1:]), indent=2))
