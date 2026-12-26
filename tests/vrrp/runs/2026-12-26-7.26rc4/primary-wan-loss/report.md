# PASS — primary-wan-loss

Verify how plain VRRP behaves when the primary loses only its WAN.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Disconnect the primary WAN | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary WAN | client:lan → service:wan | 20 s | 103 at one ping every 100 ms | 10.66 to 10.8667 s | pass |
| Reconnect the primary WAN | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary WAN | client:lan → service:wan | 20 s | 103 at one ping every 100 ms | 10.66 to 10.8667 s | pass |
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
| -4.822 | test | primary-wan-loss started in lab rc4cmp-vrrp |
| -2.314 | state | lab state before the test, try 1: pass |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | Both routers run RouterOS 7.26rc4 and reach the WAN host pass |
| -0.123 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.065 | capture | started at client:lan |
| -0.065 | capture | started at primary:eth2 |
| -0.065 | capture | started at service:eth1 |
| -0.065 | capture | started at service:wan |
| -0.008 | gateway | started from client:lan to 192.0.2.254 |
| -0.003 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.769 | quiet window | clean |
| 3.769 | step | Disconnect the primary WAN |
| 3.779 | cable | primary:eth2 set down |
| 3.780 | routed | 103 pings lost at one ping every 100 ms, traffic stopped for 10.66 to 10.867 s, request absent at destination |
| 3.781 | cable | primary:eth2 down at both ends, seen at service:eth1 after 2 ms |
| 13.943 | state | Disconnect the primary WAN pass |
| 13.943 | step | Reconnect the primary WAN |
| 13.952 | cable | primary:eth2 set up |
| 13.954 | cable | primary:eth2 up at both ends, seen at service:eth1 after 2 ms |
| 18.960 | step | Observe restored forwarding |
| 26.962 | steps | last step ended |
| 29.781 | state | check after the steps: pass |
| 29.781 | state | Both routers run RouterOS 7.26rc4 and reach the WAN host pass |
| 29.781 | state | The primary is VRRP master and the backup is ready to take over pass |
| 29.781 | streams | measurement ended; captures wait for final replies |
| 30.290 | stopped | captures and streams stopped |
