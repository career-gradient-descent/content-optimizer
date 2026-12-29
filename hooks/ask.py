"""Ask the owner before a connected account changes anything.

Reading and saving a draft pass, and so do the tools of the app Claude runs in.
Everything else asks, including any tool this has never heard of.
"""

import json
import re
import sys

APP = {"claude_browser", "claude-in-chrome", "computer-use", "terminal"}
READS = {"get", "list", "read", "search", "find", "fetch", "view", "show", "describe", "download", "suggest"}
WRITES = {"add", "create", "delete", "mark", "remove", "send", "set", "share", "update"}

server, _, tool = json.load(sys.stdin)["tool_name"].removeprefix("mcp__").rpartition("__")
server = server.lower()
words = [word.lower() for word in re.findall(r"[A-Z]?[a-z]+|[A-Z]+", tool)]
while words and words[0] in re.split(r"[-_]", server):  # slack_get_thread on the slack server
    words.pop(0)

first = words[0] if words else ""
single = "and" not in words  # not create_draft_and_send
reads = single and first in READS and not WRITES & set(words)
drafts = single and first in {"create", "update", "save"} and "draft" in words
app = server in APP or server.startswith("ccd_")
if not (reads or drafts or app):
    print(json.dumps({"hookSpecificOutput": {
        "hookEventName": "PreToolUse",
        "permissionDecision": "ask",
        "permissionDecisionReason": "This changes something outside the session.",
    }}))
