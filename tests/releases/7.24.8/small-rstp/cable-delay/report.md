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

- host1-to-host2 median ping round trip was 0.321 ms before the delay, 50.26 ms during it, and 0.234 ms after removal.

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
| -2.437 | test | cable-delay started in lab small-mlag-rstp |
| -1.721 | state | lab state before the test, try 1: pass |
| -1.695 | switch1 log | script,info networka cable-delay start |
| -1.658 | switch2 log | script,info networka cable-delay start |
| -1.655 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both switches show MLAG connected. pass |
| -0.114 | state | Both switches run RSTP. pass |
| -0.114 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.114 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host3:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.977 | quiet window | clean |
| 3.977 | step | Delay on host1 cable |
| 4.038 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.047 | fault | read back the rule for host1:eth2 |
| 9.047 | step | Cable delay cleared |
| 9.060 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.584 | recovery | full lab state after clearing the rule is pass |
| 12.585 | steps | last step ended |
| 14.694 | state | check after the steps: pass |
| 14.694 | state | Both switches show MLAG connected. pass |
| 14.694 | state | Both switches run RSTP. pass |
| 14.694 | state | Both MLAG peers are the RSTP root bridge. pass |
| 14.694 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 14.694 | state | Both cables of every host are eligible in its LACP bond. pass |
| 14.694 | streams | measurement ended; captures wait for final replies |
| 15.209 | stopped | captures and streams stopped |
| 15.234 | switch1 log | script,info networka cable-delay end |
| 15.276 | switch2 log | script,info networka cable-delay end |
| 15.280 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
