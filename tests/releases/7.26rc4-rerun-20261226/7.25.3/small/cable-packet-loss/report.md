# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 379 at one ping every 100 ms | 39.312 to 40.5443 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 379 at one ping every 100 ms | 39.312 to 40.5443 s | fail |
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

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 228 frames (114 from 52:54:00:60:32:01, 114 from 52:54:00:a5:0e:01), most in 10 s: 52, from 5.96662 s (One-way cable loss), most in 1 s: 12 · pass.
- switch2:eth1 · 228 frames (114 from 52:54:00:60:32:01, 114 from 52:54:00:a5:0e:01), most in 10 s: 52, from 5.96661 s (One-way cable loss), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.950 | test | cable-packet-loss started in lab small-mlag |
| -0.438 | state | lab state before the test, try 1: pass |
| -0.398 | switch1 log | script,info networka cable-packet-loss start |
| -0.362 | switch2 log | script,info networka cable-packet-loss start |
| -0.352 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | Both switches show MLAG connected. pass |
| -0.112 | state | Both switches run with spanning tree off. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host3:bond0 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.003 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.882 | quiet window | clean |
| 3.882 | step | One-way cable loss |
| 3.884 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 3.887 | fault | read back the rule for host1:eth2 |
| 3.950 | host1-to-host2 | 379 pings lost at one ping every 100 ms, traffic stopped for 39.312 to 40.544 s, reply absent at destination, reply absent at source, request absent at destination |
| 28.887 | step | Cable loss cleared |
| 28.894 | fault | removed the rule for host1:eth2, 104 packets dropped |
| 44.058 | recovery | full lab state after clearing the rule is pass |
| 49.059 | steps | last step ended |
| 49.943 | state | check after the steps: pass |
| 49.943 | state | Both switches show MLAG connected. pass |
| 49.943 | state | Both switches run with spanning tree off. pass |
| 49.943 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.943 | streams | measurement ended; captures wait for final replies |
| 50.453 | stopped | captures and streams stopped |
| 50.480 | switch1 log | script,info networka cable-packet-loss end |
| 50.507 | switch2 log | script,info networka cable-packet-loss end |
| 50.510 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
