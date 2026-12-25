# PASS — cable-delay

Delay traffic leaving host1 on its cable to switch2 while measuring delivery on all three streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Delay on host1 cable | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Delay on host1 cable** · pass

- host1-to-host2 median ping round trip was 0.512 ms before the delay, 50.278 ms during it, and 0.254 ms after removal.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.168 | test | cable-delay started in lab small-strict |
| -0.532 | state | lab state before the test, try 1: pass |
| -0.497 | switch1 log | script,info networka cable-delay start |
| -0.465 | switch2 log | script,info networka cable-delay start |
| -0.461 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both switches show MLAG connected. pass |
| -0.116 | state | Both switches run with spanning tree off. pass |
| -0.116 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host3:bond0 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.989 | quiet window | clean |
| 3.989 | step | Delay on host1 cable |
| 4.012 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.023 | fault | read back the rule for host1:eth2 |
| 9.023 | step | Cable delay cleared |
| 9.039 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.549 | recovery | full lab state after clearing the rule is pass |
| 12.550 | steps | last step ended |
| 13.495 | state | check after the steps: pass |
| 13.495 | state | Both switches show MLAG connected. pass |
| 13.495 | state | Both switches run with spanning tree off. pass |
| 13.495 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 13.495 | state | Both cables of every host are eligible in its LACP bond. pass |
| 13.495 | streams | measurement ended; captures wait for final replies |
| 14.007 | stopped | captures and streams stopped |
| 14.033 | switch1 log | script,info networka cable-delay end |
| 14.063 | switch2 log | script,info networka cable-delay end |
| 14.068 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
