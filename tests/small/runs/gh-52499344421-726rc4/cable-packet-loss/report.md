# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 348 at one ping every 100 ms | 36.088 to 40.3111 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 348 at one ping every 100 ms | at least 36.088 s | fail |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:via-switch1 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 230 frames (115 from 52:54:00:22:60:01, 115 from 52:54:00:d0:ea:01), most in 10 s: 50, from 14.1443 s (One-way cable loss), most in 1 s: 12 · pass.
- switch2:eth1 · 230 frames (115 from 52:54:00:22:60:01, 115 from 52:54:00:d0:ea:01), most in 10 s: 50, from 14.1443 s (One-way cable loss), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.036 | test | cable-packet-loss started in lab small-mlag |
| -0.453 | state | lab state before the test, try 1: pass |
| -0.427 | switch1 log | script,info networka cable-packet-loss start |
| -0.388 | switch2 log | script,info networka cable-packet-loss start |
| -0.382 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.120 | state | Both switches run with spanning tree off. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.064 | capture | started at host3:bond0 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.082 | quiet window | clean |
| 4.082 | step | One-way cable loss |
| 4.085 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.090 | fault | read back the rule for host1:eth2 |
| 4.151 | host1-to-host2 | 348 pings lost at one ping every 100 ms, traffic stopped for 36.088 to 40.311 s, reply absent at destination, reply absent at source, request absent at destination |
| 29.090 | step | Cable loss cleared |
| 29.100 | fault | removed the rule for host1:eth2, 111 packets dropped |
| 44.099 | recovery | full lab state after clearing the rule is pass |
| 49.100 | steps | last step ended |
| 49.973 | state | check after the steps: pass |
| 49.973 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.973 | state | Both switches run with spanning tree off. pass |
| 49.973 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.973 | streams | measurement ended; captures wait for final replies |
| 50.484 | stopped | captures and streams stopped |
| 50.519 | switch1 log | script,info networka cable-packet-loss end |
| 50.563 | switch2 log | script,info networka cable-packet-loss end |
| 50.570 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
