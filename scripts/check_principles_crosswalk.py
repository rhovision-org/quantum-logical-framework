#!/usr/bin/env python3
"""Check that the claim ledger and the principles registry cannot silently disagree.

Reads data/principles_crosswalk.json and verifies:
  1. every JSON file under claim_records/ has exactly one entry, with matching
     record_id and record_type;
  2. each entry's ledger_evidence_status equals the record's current
     evidence_status (a change forces the entry to be reviewed);
  3. every registry ID exists in Principles.md;
  4. comparator_for_promoted_row entries point at rows marked Promoted, and
     anchor_for_row_awaiting_comparator entries at rows Awaiting comparator;
  5. every Promoted B row in Principles.md §D is either named by a record or
     listed under promoted_rows_without_record.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ROLES = {"comparator_for_promoted_row", "anchor_for_row_awaiting_comparator",
         "formal_anchor", "exception_hunt", "unmapped"}


def b_row_status(text: str) -> dict[str, str]:
    rows = {}
    for line in text.splitlines():
        m = re.match(r"\| \*\*(B\d+)\*\* \|", line)
        if m:
            rows[m.group(1)] = line.rstrip().rstrip("|").rsplit("|", 1)[-1].strip()
    return rows


def main() -> int:
    cw = json.loads((ROOT / "data/principles_crosswalk.json").read_text())
    registry = (ROOT / "Principles.md").read_text()
    rows = b_row_status(registry)
    errors: list[str] = []
    files = {str(p.relative_to(ROOT)) for p in (ROOT / "claim_records").rglob("*.json")}
    seen: dict[str, int] = {}
    named_promoted: set[str] = set()
    for e in cw["records"]:
        f = e["file"]
        seen[f] = seen.get(f, 0) + 1
        if f not in files:
            errors.append(f"{f}: in crosswalk but not in claim_records/")
            continue
        d = json.loads((ROOT / f).read_text())
        for k in ("record_id", "record_type"):
            if d.get(k) != e[k]:
                errors.append(f"{f}: {k} {d.get(k)!r} != crosswalk {e[k]!r}")
        if d.get("evidence_status") != e["ledger_evidence_status"]:
            errors.append(f"{f}: evidence_status changed; review its crosswalk entry")
        if e["role"] not in ROLES:
            errors.append(f"{f}: unknown role {e['role']!r}")
        if e["role"] != "unmapped" and not e["registry_ids"]:
            errors.append(f"{f}: role {e['role']} needs a registry ID")
        for rid in e["registry_ids"]:
            if not re.search(rf"\b{re.escape(rid)}\b", registry):
                errors.append(f"{f}: registry ID {rid} not in Principles.md")
            if e["role"] == "comparator_for_promoted_row":
                named_promoted.add(rid)
                if "Promoted" not in rows.get(rid, ""):
                    errors.append(f"{f}: {rid} is not marked Promoted in Principles.md §D")
            if e["role"] == "anchor_for_row_awaiting_comparator" and "Awaiting comparator" not in rows.get(rid, ""):
                errors.append(f"{f}: {rid} is not marked Awaiting comparator in Principles.md §D")
    for f in sorted(files - set(seen)):
        errors.append(f"{f}: missing from data/principles_crosswalk.json")
    for f, n in seen.items():
        if n > 1:
            errors.append(f"{f}: {n} crosswalk entries")
    promoted = {r for r, st in rows.items() if "Promoted" in st}
    listed = set(cw.get("promoted_rows_without_record", {}))
    for r in sorted(promoted - named_promoted - listed):
        errors.append(f"{r}: Promoted in Principles.md but named by no record and not listed as without one")
    for r in sorted(listed - promoted):
        errors.append(f"{r}: listed as promoted without record but not Promoted in Principles.md")
    for msg in errors:
        print("FAIL", msg)
    if errors:
        return 1
    print(f"OK: {len(files)} claim records mapped; {len(promoted)} promoted rows accounted for")
    return 0


if __name__ == "__main__":
    sys.exit(main())
