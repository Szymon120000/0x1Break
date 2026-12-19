#!/bin/bash
set -u
cd ~/27.0.1-jb
PY=~/.cache/israce-installer/pymobiledevice3-venv/bin/pymobiledevice3
DM=/run/user/1000/0x1break-installer/netmuxd.sock
UD=<DEVICE_UDID>
for name in "$@"; do
  out="work/live_test_20261219/$name"
  "$PY" syslog live --usbmux "$DM" --udid "$UD" -e 'AVE|videocodecd|panic|0x1Break' > "$out.syslog.log" 2> "$out.syslog.err" &
  spid=$!
  sleep 2
  python3 tools/0x1break-ctl.py --host <DEVICE_IP> script "$out.txt" > "$out.log" 2>&1
  rc=$?
  sleep 3
  kill "$spid" 2>/dev/null
  wait "$spid" 2>/dev/null
  echo "CASE $name rc=$rc"
  tail -n 12 "$out.log"
  python3 tools/0x1break-ctl.py --host <DEVICE_IP> status || true
done
