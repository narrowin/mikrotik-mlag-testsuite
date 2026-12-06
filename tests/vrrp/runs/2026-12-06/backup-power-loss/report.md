# PASS — backup-power-loss

Verify that the primary keeps forwarding while the backup loses power and rejoins.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Power off the backup | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power off the backup | client:lan → service:wan | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the backup | client:lan → 192.0.2.254 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Restore power to the backup | client:lan → service:wan | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power off the backup state** · pass
- The primary is VRRP master · pass

**Power loss of backup** · pass

- Data cables lost carrier and the guest was paused for 8.106 s.
- The new boot was detected at +25.698 s, with all lab checks passing at +30.790 s after power-on dispatch, against a 120 s recovery deadline.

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
| -8.818 | test | backup-power-loss started in lab vrrp |
| -4.414 | state | lab state before the test, try 1: pass |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| -0.116 | state | The primary is VRRP master and the backup is ready to take over pass |
| -0.059 | capture | started at client:lan |
| -0.058 | capture | started at service:wan |
| -0.005 | gateway | started from client:lan to 192.0.2.254 |
| -0.002 | routed | started from client:lan to service:wan at 198.51.100.10 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.771 | quiet window | clean |
| 3.771 | step | Power off the backup |
| 3.874 | power | cutting power to backup |
| 5.957 | power | backup off and all data cables down |
| 14.026 | state | Power off the backup pass |
| 14.026 | step | Restore power to the backup |
| 14.064 | power | restoring power to backup |
| 15.111 | power | backup running and all data cables up |
| 44.854 | recovery | full lab state after the power loss of backup: pass |
| 50.855 | steps | last step ended |
| 55.780 | state | check after the steps: pass |
| 55.780 | state | Both routers run RouterOS 7.24.7 and reach the WAN host pass |
| 55.780 | state | The primary is VRRP master and the backup is ready to take over pass |
| 55.780 | streams | measurement ended; captures wait for final replies |
| 56.284 | stopped | captures and streams stopped |
