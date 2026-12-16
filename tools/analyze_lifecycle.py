#!/usr/bin/env python3
"""Parse existing tools/monitor.c output into a cautious lifecycle timeline.

This tool is passive: it reads a saved monitor log and never accesses a VM,
device, kernel memory, or live process.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path
from typing import Any

NUMBER = re.compile(r"(?P<key>[A-Za-z][A-Za-z0-9_]*):?(?P<value>[^\\s]+)")
TIME = re.compile(r"\\bt=(?P<time>-?\\d+(?:\\.\\d+)?)\\b")


def parse_line(line: str, line_number: int) -> dict[str, Any] | None:
    tm = TIME.search(line)
    if not tm:
        return None
    record: dict[str, Any] = {
        "line": line_number,
        "time_ms": float(tm.group("time")),
        "kind": "heartbeat" if " HEARTBEAT " in line else "sample",
        "raw": line.rstrip("\\n"),
        "fields": {},
    }
    for match in NUMBER.finditer(line[tm.end():]):
        key, value = match.group("key"), match.group("value").rstrip(",")
        if key == "extra":
            record["fields"][key] = value
            continue
        try:
            record["fields"][key] = int(value, 0)
        except ValueError:
            record["fields"][key] = value
    return record


def changed_fields(previous: dict[str, Any], current: dict[str, Any]) -> dict[str, dict[str, Any]]:
    keys = set(previous) | set(current)
    return {
        key: {"from": previous.get(key), "to": current.get(key)}
        for key in sorted(keys)
        if previous.get(key) != current.get(key)
    }


def analyze(records: list[dict[str, Any]]) -> dict[str, Any]:
    events: list[dict[str, Any]] = []
    previous: dict[str, Any] = {}
    first_tag_time: float | None = None
    last_tag_time: float | None = None
    tag_seen = False
    tag_gone_time: float | None = None
    for rec in records:
        fields = rec["fields"]
        changes = changed_fields(previous, fields) if previous else {}
        if changes:
            events.append({
                "time_ms": rec["time_ms"],
                "line": rec["line"],
                "kind": "sample_change",
                "changes": changes,
                "interpretation": "Observed sampled-field change; causal lifecycle event is not established.",
            })
        present = fields.get("wpresent")
        watched = fields.get("watch")
        if present == 1:
            if first_tag_time is None:
                first_tag_time = rec["time_ms"]
            last_tag_time = rec["time_ms"]
            tag_seen = True
        elif present == 0 and tag_seen and tag_gone_time is None:
            tag_gone_time = rec["time_ms"]
            events.append({
                "time_ms": rec["time_ms"],
                "line": rec["line"],
                "kind": "watched_tag_not_seen",
                "tag": watched,
                "interpretation": "The watched tag was absent from this sampled registry walk; this does not prove object free or finalization.",
            })
        previous = fields

    return {
        "schema_version": 1,
        "source": "tools/monitor.c text log",
        "sampling_warning": (
            "Samples are periodic snapshots. A transition is bounded by adjacent samples; "
            "absence can also reflect traversal/translation failure. This report does not "
            "identify finalize scheduling, stop entry, object free, or causality."
        ),
        "sample_count": len(records),
        "time_range_ms": (
            [records[0]["time_ms"], records[-1]["time_ms"]] if records else None
        ),
        "watched_tag": {
            "first_seen_ms": first_tag_time,
            "last_seen_ms": last_tag_time,
            "first_absent_sample_ms": tag_gone_time,
            "status": (
                "observed_then_absent_in_sample"
                if tag_seen and tag_gone_time is not None
                else "observed"
                if tag_seen
                else "not_observed"
            ),
        },
        "events": events,
        "samples": records,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path, help="saved tools/monitor output")
    parser.add_argument("-o", "--output", type=Path, help="write JSON here (default: stdout)")
    args = parser.parse_args()
    try:
        lines = args.log.read_text(encoding="utf-8", errors="replace").splitlines()
    except OSError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2
    records = [rec for i, line in enumerate(lines, 1) if (rec := parse_line(line, i))]
    result = analyze(records)
    rendered = json.dumps(result, indent=2, sort_keys=True) + "\\n"
    if args.output:
        args.output.write_text(rendered, encoding="utf-8")
    else:
        sys.stdout.write(rendered)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
