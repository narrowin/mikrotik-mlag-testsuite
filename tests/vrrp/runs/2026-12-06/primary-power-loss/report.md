# PASS — primary-power-loss

Verify backup takeover and primary preemption with continuous client probes.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Power off the primary | client:lan → 192.0.2.254 | 5 s | 30 at one ping every 100 ms | 3.01923 to 3.22452 s | pass |
| Power off the primary | client:lan → service:wan | 5 s | 30 at one ping every 100 ms | 3.01889 to 3.22552 s | pass |
| Restore power to the primary | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the primary | client:lan → service:wan | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power off the primary state** · pass
- The backup is VRRP master · pass

**Power loss of primary** · pass

- Data cables lost carrier and the guest was paused for 12.087 s.
- The new boot was detected at +30.102 s, with all lab checks passing at +35.236 s after power-on dispatch, against a 120 s recovery deadline.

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
| -8.699 | test | primary-power-loss started in lab vrrp |
| -4.367 | state | lab state before the test, try 1: pass |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| -0.114 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.058 | capture | started at client:lan |
| -0.057 | capture | started at service:wan |
| -0.006 | gateway | started from client:lan to 192.0.2.254 |
| -0.001 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.910 | quiet window | clean |
| 3.912 | step | Power off the primary |
| 4.101 | power | cutting power to primary |
| 4.208 | routed | 30 pings lost at one ping every 100 ms, traffic stopped for 3.019 to 3.226 s, request absent at destination |
| 4.231 | gateway | 30 pings lost at one ping every 100 ms, traffic stopped for 3.019 to 3.225 s, reply absent at source |
| 6.291 | power | primary off and all data cables down |
| 18.344 | state | Power off the primary pass |
| 18.345 | step | Restore power to the primary |
| 18.378 | power | restoring power to primary |
| 19.126 | power | primary running and all data cables up |
| 53.614 | recovery | full lab state after the power loss of primary: pass |
| 59.617 | steps | last step ended |
| 64.536 | state | check after the steps: pass |
| 64.536 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| 64.536 | state | The primary is VRRP master and the backup is ready to take over pass |
| 64.536 | streams | measurement ended; captures wait for final replies |
| 65.043 | stopped | captures and streams stopped |
