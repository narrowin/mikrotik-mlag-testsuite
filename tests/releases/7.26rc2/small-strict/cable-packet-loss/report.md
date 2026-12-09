# PASS — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 30 at one ping every 100 ms | 3.01603 to 3.22401 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 3 at one ping every 100 ms | 0.207988 to 0.41601 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
| -2.213 | test | cable-packet-loss started in lab small-strict |
| -1.600 | state | lab state before the test, try 1: pass |
| -1.562 | switch1 log | script,info networka cable-packet-loss start |
| -1.528 | switch2 log | script,info networka cable-packet-loss start |
| -1.524 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | Both switches show MLAG connected. pass |
| -0.115 | state | Both switches run with spanning tree off. pass |
| -0.115 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host3:bond0 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.005 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.011 | quiet window | clean |
| 4.011 | step | One-way cable loss |
| 4.015 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.020 | fault | read back the rule for host1:eth2 |
| 4.047 | host1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination |
| 6.914 | switch2 log | interface,info host1 link down |
| 29.020 | step | Cable loss cleared |
| 29.031 | fault | removed the rule for host1:eth2, 49 packets dropped |
| 43.434 | switch2 log | interface,info host1 link up |
| 43.463 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 44.184 | recovery | full lab state after clearing the rule is pass |
| 49.185 | steps | last step ended |
| 51.124 | state | check after the steps: pass |
| 51.124 | state | Both switches show MLAG connected. pass |
| 51.124 | state | Both switches run with spanning tree off. pass |
| 51.124 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 51.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.124 | streams | measurement ended; captures wait for final replies |
| 51.639 | stopped | captures and streams stopped |
| 51.667 | switch1 log | script,info networka cable-packet-loss end |
| 51.695 | switch2 log | script,info networka cable-packet-loss end |
| 51.697 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
