#!/usr/bin/env python3
import json, os, subprocess, sys

d = json.load(sys.stdin)
cwd = d.get("workspace", {}).get("current_dir") or d.get("cwd", "")
model = d.get("model", {}).get("display_name", "?")
cost = d.get("cost", {}).get("total_cost_usd")
ctx = d.get("context_window", {}).get("used_percentage")

try:
    branch = subprocess.run(["git", "-C", cwd, "branch", "--show-current"],
                            capture_output=True, text=True, timeout=1).stdout.strip()
except Exception:
    branch = ""

parts = [f"\033[36m{model}\033[0m", f"\033[34m{os.path.basename(cwd)}\033[0m"]
if branch:
    parts.append(f"\033[35m {branch}\033[0m")
if ctx is not None:
    color = 31 if ctx >= 80 else 33 if ctx >= 60 else 32
    parts.append(f"\033[{color}mctx {ctx:.0f}%\033[0m")
if cost:
    parts.append(f"\033[90m${cost:.2f}\033[0m")
print(" │ ".join(parts))
