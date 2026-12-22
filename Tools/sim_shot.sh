#!/bin/bash
SIMCTL=/Library/Developer/PrivateFrameworks/CoreSimulator.framework/Versions/A/Resources/bin/simctl
UDID=C2B331E7-04F5-4BFD-95B0-33F2971CD5FA
URL="$1"; OUT="$2"; WAIT="${3:-2.5}"
if [ -n "$URL" ]; then
  SIMCTL_CHILD_HV_OPEN_URL="$URL" "$SIMCTL" launch --terminate-running-process "$UDID" com.arseny.homeviewos17 >/dev/null 2>&1
else
  "$SIMCTL" launch --terminate-running-process "$UDID" com.arseny.homeviewos17 >/dev/null 2>&1
fi
sleep "$WAIT"
"$SIMCTL" io "$UDID" screenshot "$OUT" >/dev/null 2>&1
