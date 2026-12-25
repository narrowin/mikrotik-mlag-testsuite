# PASS — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39199 to 2.60001 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 3 at one ping every 100 ms | 0.208016 to 0.415991 s | pass |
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
| -1.161 | test | cable-packet-loss started in lab small-strict |
| -0.514 | state | lab state before the test, try 1: pass |
| -0.486 | switch1 log | script,info networka cable-packet-loss start |
| -0.456 | switch2 log | script,info networka cable-packet-loss start |
| -0.449 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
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
| 3.998 | quiet window | clean |
| 3.998 | step | One-way cable loss |
| 4.001 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.006 | fault | read back the rule for host1:eth2 |
| 4.049 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.392 to 2.6 s, request absent at destination |
| 6.262 | switch2 log | interface,info host1 link down |
| 29.007 | step | Cable loss cleared |
| 29.018 | fault | removed the rule for host1:eth2, 41 packets dropped |
| 42.561 | switch2 log | interface,info host1 link up |
| 42.633 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 43.377 | recovery | full lab state after clearing the rule is pass |
| 48.377 | steps | last step ended |
| 49.303 | state | check after the steps: pass |
| 49.303 | state | Both switches show MLAG connected. pass |
| 49.303 | state | Both switches run with spanning tree off. pass |
| 49.303 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 49.303 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.303 | streams | measurement ended; captures wait for final replies |
| 49.820 | stopped | captures and streams stopped |
| 49.854 | switch1 log | script,info networka cable-packet-loss end |
| 49.893 | switch2 log | script,info networka cable-packet-loss end |
| 49.896 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
