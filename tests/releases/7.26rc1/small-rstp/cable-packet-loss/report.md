# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 271 at one ping every 100 ms | 28.08 to 39.7523 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 271 at one ping every 100 ms | at least 28.08 s | fail |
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
| -2.339 | test | cable-packet-loss started in lab small-mlag-rstp |
| -1.672 | state | lab state before the test, try 1: pass |
| -1.644 | switch1 log | script,info networka cable-packet-loss start |
| -1.609 | switch2 log | script,info networka cable-packet-loss start |
| -1.607 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both switches show MLAG connected. pass |
| -0.111 | state | Both switches run RSTP. pass |
| -0.111 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.111 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.058 | capture | started at host3:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.002 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.994 | quiet window | clean |
| 3.994 | step | One-way cable loss |
| 3.997 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.001 | fault | read back the rule for host1:eth2 |
| 4.050 | host1-to-host2 | 271 pings lost at one ping every 100 ms, traffic stopped for 28.08 to 39.752 s, reply absent at source, request absent at destination |
| 29.001 | step | Cable loss cleared |
| 29.010 | fault | removed the rule for host1:eth2, 71 packets dropped |
| 43.539 | recovery | full lab state after clearing the rule is pass |
| 48.539 | steps | last step ended |
| 50.671 | state | check after the steps: pass |
| 50.671 | state | Both switches show MLAG connected. pass |
| 50.671 | state | Both switches run RSTP. pass |
| 50.671 | state | Both MLAG peers are the RSTP root bridge. pass |
| 50.671 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 50.671 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.671 | streams | measurement ended; captures wait for final replies |
| 51.186 | stopped | captures and streams stopped |
| 51.208 | switch1 log | script,info networka cable-packet-loss end |
| 51.229 | switch2 log | script,info networka cable-packet-loss end |
| 51.232 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
