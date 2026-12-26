# PASS — primary-power-loss

Verify backup takeover and primary preemption with continuous client probes.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Power off the primary | client:lan → 192.0.2.254 | 5 s | 27 at one ping every 100 ms | 2.70913 to 2.92228 s | pass |
| Power off the primary | client:lan → service:wan | 5 s | 27 at one ping every 100 ms | 2.71208 to 2.92215 s | pass |
| Restore power to the primary | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the primary | client:lan → service:wan | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power off the primary state** · pass
- The backup is VRRP master · pass

**Power loss of primary** · pass

- Data cables lost carrier and the guest was paused for 12.108 s.
- The new boot was detected at +25.994 s, with all lab checks passing at +30.729 s after power-on dispatch, against a 120 s recovery deadline.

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
| -4.901 | test | primary-power-loss started in lab rc4cmp-vrrp |
| -2.327 | state | lab state before the test, try 1: pass |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both routers run RouterOS 7.26rc4 and reach the WAN host pass |
| -0.121 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.064 | capture | started at client:lan |
| -0.064 | capture | started at service:wan |
| -0.007 | gateway | started from client:lan to 192.0.2.254 |
| -0.001 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.752 | quiet window | clean |
| 3.752 | step | Power off the primary |
| 3.811 | power | cutting power to primary |
| 3.898 | routed | 27 pings lost at one ping every 100 ms, traffic stopped for 2.712 to 2.922 s, request absent at destination |
| 3.901 | gateway | 27 pings lost at one ping every 100 ms, traffic stopped for 2.709 to 2.922 s, reply absent at source |
| 4.918 | power | primary off and all data cables down |
| 17.000 | state | Power off the primary pass |
| 17.000 | step | Restore power to the primary |
| 17.026 | power | restoring power to primary |
| 17.454 | power | primary running and all data cables up |
| 47.755 | recovery | full lab state after the power loss of primary: pass |
| 53.759 | steps | last step ended |
| 56.578 | state | check after the steps: pass |
| 56.578 | state | Both routers run RouterOS 7.26rc4 and reach the WAN host pass |
| 56.578 | state | The primary is VRRP master and the backup is ready to take over pass |
| 56.578 | streams | measurement ended; captures wait for final replies |
| 57.084 | stopped | captures and streams stopped |
