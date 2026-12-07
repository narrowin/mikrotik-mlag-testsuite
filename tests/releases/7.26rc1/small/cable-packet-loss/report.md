# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 41 at one ping every 100 ms | at least 4.16002 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 50 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.632 | test | cable-packet-loss started in lab small-mlag |
| -1.086 | state | lab state before the test, try 1: pass |
| -1.053 | switch1 log | script,info networka cable-packet-loss start |
| -1.016 | switch2 log | script,info networka cable-packet-loss start |
| -1.011 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.110 | state | check before the steps: pass |
| -0.110 | state | Both switches show MLAG connected. pass |
| -0.110 | state | Both switches run with spanning tree off. pass |
| -0.110 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host3:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.001 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.954 | quiet window | clean |
| 3.954 | step | One-way cable loss |
| 3.957 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 3.961 | fault | read back the rule for host1:eth2 |
| 4.052 | host1-to-host2 | 41 pings lost at one ping every 100 ms, traffic stopped for 4.16 to 40.391 s, request absent at destination |
| 28.961 | step | Cable loss cleared |
| 28.971 | fault | removed the rule for host1:eth2, 62 packets dropped |
| 43.957 | recovery | full lab state after clearing the rule is pass |
| 48.957 | steps | last step ended |
| 50.421 | state | check after the steps: pass |
| 50.421 | state | Both switches show MLAG connected. pass |
| 50.421 | state | Both switches run with spanning tree off. pass |
| 50.421 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.421 | streams | measurement ended; captures wait for final replies |
| 50.934 | stopped | captures and streams stopped |
| 50.973 | switch1 log | script,info networka cable-packet-loss end |
| 51.008 | switch2 log | script,info networka cable-packet-loss end |
| 51.010 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
