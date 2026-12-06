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
| -10.510 | test | baseline started in lab vrrp |
| -4.415 | state | lab state before the test, try 1: pass |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| -0.111 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.058 | capture | started at client:lan |
| -0.058 | capture | started at service:wan |
| -0.006 | gateway | started from client:lan to 192.0.2.254 |
| -0.002 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.764 | quiet window | clean |
| 3.764 | step | Observe normal forwarding |
| 13.765 | steps | last step ended |
| 18.671 | state | check after the steps: pass |
| 18.671 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| 18.671 | state | The primary is VRRP master and the backup is ready to take over pass |
| 18.671 | streams | measurement ended; captures wait for final replies |
| 19.229 | stopped | captures and streams stopped |
