# PASS — baseline

Verify the virtual gateway and routed path before withdrawing either router or WAN cable.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Observe normal forwarding | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Observe normal forwarding | client:lan → service:wan | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- client:lan → 192.0.2.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- client:lan → service:wan · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- client:lan → 192.0.2.254 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- client:lan → service:wan · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -65.398 | test | baseline started in lab rc4cmp-vrrp |
| -46.043 | state | lab state before the test, try 1: error |
| -16.833 | state | lab state before the test, try 2: fail |
| -9.563 | state | lab state before the test, try 3: error |
| -2.314 | state | lab state before the test, try 4: pass |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | Both routers run RouterOS 7.26rc4 and reach the WAN host pass |
| -0.132 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.072 | capture | started at client:lan |
| -0.071 | capture | started at service:wan |
| -0.014 | gateway | started from client:lan to 192.0.2.254 |
| -0.006 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.911 | quiet window | clean |
| 3.912 | step | Observe normal forwarding |
| 13.914 | steps | last step ended |
| 16.763 | state | check after the steps: pass |
| 16.763 | state | Both routers run RouterOS 7.26rc4 and reach the WAN host pass |
| 16.763 | state | The primary is VRRP master and the backup is ready to take over pass |
| 16.763 | streams | measurement ended; captures wait for final replies |
| 17.268 | stopped | captures and streams stopped |
