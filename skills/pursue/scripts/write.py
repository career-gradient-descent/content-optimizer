# /// script
# requires-python = ">=3.11"
# ///
"""Have Gemini write the prose: write.py < brief.md, run where voice.md is.

The key comes from GEMINI_API_KEY, or from a network secret
that adds the x-goog-api-key header on the way out. Use a billed project: on the
free tier Google may read what is sent.
"""

import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path

MODEL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-4-neon"
ROLE = """You write for one person, in their voice. The brief gives you what the reader should come to \
believe, the facts, the form, and the reader. Use only those facts, at exactly the strength they are \
stated. Return the finished text and nothing else."""


def call(url, body=None):
    headers = {"Content-Type": "application/json"}
    if key := os.getenv("GEMINI_API_KEY", "").strip():
        headers["x-goog-api-key"] = key
    data = json.dumps(body).encode() if body else None
    with urllib.request.urlopen(urllib.request.Request(url, data, headers), timeout=180) as reply:
        return json.load(reply)


craft = Path(__file__).parents[1] / "writing.md"
voice = Path("voice.md")
guides = [ROLE, craft.read_text(encoding="utf-8"), voice.read_text(encoding="utf-8") if voice.exists() else ""]

try:
    call(MODEL)  # carries nothing private: confirms the key works before anything personal leaves
    answer = call(MODEL + ":generateContent", {
        "system_instruction": {"parts": [{"text": "\n\n".join(guides)}]},
        "contents": [{"parts": [{"text": sys.stdin.read()}]}],
    })["candidates"][0]
    text = "".join(part.get("text", "") for part in answer["content"]["parts"] if not part.get("thought")).strip()
    if answer["finishReason"] != "STOP" or not text:
        raise ValueError(f"it stopped early: {answer['finishReason']}")
except urllib.error.HTTPError as error:
    sys.exit(f"No writer available: {error.code} {error.read().decode(errors='replace')[:300]}\nWrite it yourself.")
except (OSError, ValueError, LookupError) as error:
    sys.exit(f"No writer available: {error!r}\nWrite it yourself.")
print(text)
