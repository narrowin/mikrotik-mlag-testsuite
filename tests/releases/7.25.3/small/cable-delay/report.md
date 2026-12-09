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

- host1-to-host2 median ping round trip was 0.264 ms before the delay, 50.256 ms during it, and 0.243 ms after removal.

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
| -1.594 | test | cable-delay started in lab small-mlag |
| -1.061 | state | lab state before the test, try 1: pass |
| -1.036 | switch1 log | script,info networka cable-delay start |
| -1.004 | switch2 log | script,info networka cable-delay start |
| -1.001 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both switches show MLAG connected. pass |
| -0.115 | state | Both switches run with spanning tree off. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host3:bond0 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.971 | quiet window | clean |
| 3.971 | step | Delay on host1 cable |
| 4.066 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.076 | fault | read back the rule for host1:eth2 |
| 9.077 | step | Cable delay cleared |
| 9.128 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.486 | recovery | full lab state after clearing the rule is pass |
| 12.486 | steps | last step ended |
| 13.931 | state | check after the steps: pass |
| 13.931 | state | Both switches show MLAG connected. pass |
| 13.931 | state | Both switches run with spanning tree off. pass |
| 13.931 | state | Both cables of every host are eligible in its LACP bond. pass |
| 13.931 | streams | measurement ended; captures wait for final replies |
| 14.446 | stopped | captures and streams stopped |
| 14.476 | switch1 log | script,info networka cable-delay end |
| 14.504 | switch2 log | script,info networka cable-delay end |
| 14.507 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
