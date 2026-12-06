# PASS — primary-wan-loss

Verify how plain VRRP behaves when the primary loses only its WAN.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Disconnect the primary WAN | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary WAN | client:lan → service:wan | 20 s | 121 at one ping every 100 ms | 12.5156 to 12.722 s | pass |
| Reconnect the primary WAN | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary WAN | client:lan → service:wan | 20 s | 121 at one ping every 100 ms | 12.5156 to 12.722 s | pass |
| Observe restored forwarding | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Observe restored forwarding | client:lan → service:wan | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Disconnect the primary WAN state** · pass
- Both routers retain their VRRP roles · pass
- The primary loses the WAN path while the backup still has one · pass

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
| -10.636 | test | primary-wan-loss started in lab vrrp |
| -4.504 | state | lab state before the test, try 1: pass |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| -0.118 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.062 | capture | started at client:lan |
| -0.062 | capture | started at primary:eth2 |
| -0.061 | capture | started at service:eth1 |
| -0.061 | capture | started at service:wan |
| -0.007 | gateway | started from client:lan to 192.0.2.254 |
| -0.002 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.795 | quiet window | clean |
| 3.795 | step | Disconnect the primary WAN |
| 3.817 | cable | primary:eth2 set down |
| 3.820 | cable | primary:eth2 down at both ends, seen at service:eth1 after 2 ms |
| 3.913 | routed | 121 pings lost at one ping every 100 ms, traffic stopped for 12.516 to 12.722 s, request absent at destination |
| 16.048 | state | Disconnect the primary WAN pass |
| 16.049 | step | Reconnect the primary WAN |
| 16.064 | cable | primary:eth2 set up |
| 16.066 | cable | primary:eth2 up at both ends, seen at service:eth1 after 2 ms |
| 21.066 | step | Observe restored forwarding |
| 29.068 | steps | last step ended |
| 34.074 | state | check after the steps: pass |
| 34.074 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| 34.074 | state | The primary is VRRP master and the backup is ready to take over pass |
| 34.075 | streams | measurement ended; captures wait for final replies |
| 34.581 | stopped | captures and streams stopped |
