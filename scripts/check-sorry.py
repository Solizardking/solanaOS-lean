#!/usr/bin/env python3
"""Zero-sorry gate (issue #6).

Scans every tracked-style .lean file in the repo (outside build dirs and
pinned upstream checkouts) for proof holes and trust escapes in *code*,
ignoring comments and string literals:

  sorry, admit            -- unfinished proofs
  native_decide           -- trusts the compiler (Lean.ofReduceBool)
  axiom declarations      -- new assumptions

Scratch work is exempt only when explicitly marked: a path segment named
`scratch/`, or a file whose first line is `-- scratch`.
Exit status 1 on any finding. Usage: scripts/check-sorry.py [ROOT]
"""
import os, re, sys

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), "..")
SKIP_DIRS = {".lake", ".git", ".deps", "target", "node_modules"}
BANNED = re.compile(r"(?<![\w.'])(sorry|admit|native_decide)(?![\w'])")
AXIOM = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|unsafe|partial)\s+)*axiom\s", re.M)

def strip(src: str) -> str:
    """Blank out comments (nested /- -/, --) and string/char literals,
    keeping newlines so line numbers survive."""
    out, i, n, depth = [], 0, len(src), 0
    while i < n:
        c, nxt = src[i], src[i:i+2]
        if depth:
            if nxt == "/-": depth += 1; out.append("  "); i += 2; continue
            if nxt == "-/": depth -= 1; out.append("  "); i += 2; continue
            out.append("\n" if c == "\n" else " "); i += 1; continue
        if nxt == "/-": depth = 1; out.append("  "); i += 2; continue
        if nxt == "--":
            j = src.find("\n", i); j = n if j < 0 else j
            out.append(" " * (j - i)); i = j; continue
        if c == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            seg = src[i:j+1]
            out.append("".join("\n" if ch == "\n" else " " for ch in seg)); i = j + 1; continue
        out.append(c); i += 1
    return "".join(out)

findings, scanned = [], 0
for dirpath, dirnames, filenames in os.walk(ROOT):
    dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS]
    rel_dir = os.path.relpath(dirpath, ROOT)
    if "scratch" in rel_dir.split(os.sep):
        continue
    for fn in filenames:
        if not fn.endswith(".lean"):
            continue
        path = os.path.join(dirpath, fn)
        with open(path, encoding="utf-8") as f:
            src = f.read()
        if src.startswith("-- scratch"):
            continue
        scanned += 1
        code = strip(src)
        for lineno, line in enumerate(code.split("\n"), 1):
            for m in BANNED.finditer(line):
                findings.append(f"{os.path.relpath(path, ROOT)}:{lineno}: `{m.group(1)}`")
        for m in AXIOM.finditer(code):
            lineno = code.count("\n", 0, m.start()) + 1
            findings.append(f"{os.path.relpath(path, ROOT)}:{lineno}: `axiom` declaration")

if findings:
    print(f"sorry-check FAILED: {len(findings)} finding(s) in {scanned} files")
    print("\n".join(findings))
    sys.exit(1)
print(f"sorry-check OK: {scanned} .lean files, 0 sorry / admit / native_decide / axiom")
