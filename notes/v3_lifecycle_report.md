# ISRace v3.0 — Lifecycle Verification Report

**Status:** diagnostic tooling baseline added; no new device or VM experiment has been run by this change.

## Scope

This milestone adds a passive parser for previously captured `tools/monitor.c` output. It does not change the iOS app, invoke IOKit, access guest RAM, inspect live kernel state, or attempt exploitation.

## Evidence inherited from v2.9

The supplied v2.9 record reports that the watched `e500` tag was observed during registration and that all 240 tagged nodes disappeared between adjacent host-monitor samples. The recorded final registry count returned to the 16,384 helper nodes plus three system nodes.

**Classification: OBSERVED (as documented in the v2.9 notebook).** The monitor's sampling interval means the exact removal instant is not known.

## Important interpretation limits

The existing monitor samples:
- registry-list membership and per-tag counts;
- the watched owner's sampled `__state[0]`, `+0x98`, `__ipcFinal`, `__ipc`, and started byte.

These are snapshots, not event tracepoints. A changed value establishes only that two samples differed. A watched tag absent from a later sample establishes only that it was not found in that traversal. It does not independently prove:
- when finalization was scheduled;
- when `stop` began or ended;
- when an object was freed or reused;
- whether a missing node reflects cleanup versus an incomplete/failed traversal.

The parser deliberately preserves this distinction and labels events as observations.

## Added files

- `tools/analyze_lifecycle.py`: parses saved monitor output and emits JSON.
- `tools/tests/test_analyze_lifecycle.py`: unit tests for parsing and conservative interpretation.

## Run

```sh
python3 -m unittest discover -s tools/tests -v
python3 tools/analyze_lifecycle.py /path/to/monitor.log -o lifecycle-report.json
```

## Current result

- Parser implementation: added.
- Automated tests: PASS (3 tests; parser and conservative absence interpretation).
- VM comparison: NOT TESTED in this milestone.
- Physical-device comparison: NOT TESTED in this milestone.
- Kernel lifecycle transitions: NOT DIRECTLY OBSERVED by this parser.

## Next safe validation

Run the unit tests and feed the parser an archived v2.9 monitor log. Compare its JSON output with the original notebook by hand. Keep any future device/VM measurements in separate, timestamped artifacts and do not infer internal lifecycle events from sampled values alone.
