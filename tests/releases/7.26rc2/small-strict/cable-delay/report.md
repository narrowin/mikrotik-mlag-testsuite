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

- host1-to-host2 median ping round trip was 0.473 ms before the delay, 50.293 ms during it, and 0.264 ms after removal.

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
| -2.182 | test | cable-delay started in lab small-strict |
| -1.567 | state | lab state before the test, try 1: pass |
| -1.544 | switch1 log | script,info networka cable-delay start |
| -1.514 | switch2 log | script,info networka cable-delay start |
| -1.509 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both switches show MLAG connected. pass |
| -0.115 | state | Both switches run with spanning tree off. pass |
| -0.115 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.062 | capture | started at host3:bond0 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.008 | quiet window | clean |
| 4.008 | step | Delay on host1 cable |
| 4.058 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.069 | fault | read back the rule for host1:eth2 |
| 9.069 | step | Cable delay cleared |
| 9.136 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.592 | recovery | full lab state after clearing the rule is pass |
| 12.593 | steps | last step ended |
| 14.550 | state | check after the steps: pass |
| 14.550 | state | Both switches show MLAG connected. pass |
| 14.550 | state | Both switches run with spanning tree off. pass |
| 14.550 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 14.550 | state | Both cables of every host are eligible in its LACP bond. pass |
| 14.550 | streams | measurement ended; captures wait for final replies |
| 15.063 | stopped | captures and streams stopped |
| 15.091 | switch1 log | script,info networka cable-delay end |
| 15.118 | switch2 log | script,info networka cable-delay end |
| 15.118 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
