# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 375 at one ping every 100 ms | 38.896 to 39.1039 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 375 at one ping every 100 ms | 38.896 to 39.1039 s | fail |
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
- switch1:eth1 · 230 frames (115 from 52:54:00:59:31:01, 115 from 52:54:00:b8:53:01), most in 10 s: 52, from 12.8456 s (One-way cable loss), most in 1 s: 12 · pass.
- switch2:eth1 · 230 frames (115 from 52:54:00:59:31:01, 115 from 52:54:00:b8:53:01), most in 10 s: 52, from 12.8456 s (One-way cable loss), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.939 | test | cable-packet-loss started in lab small-mlag |
| -0.417 | state | lab state before the test, try 1: pass |
| -0.385 | switch1 log | script,info networka cable-packet-loss start |
| -0.359 | switch2 log | script,info networka cable-packet-loss start |
| -0.359 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.119 | state | Both switches run with spanning tree off. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:via-switch1 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.008 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.071 | quiet window | clean |
| 4.071 | step | One-way cable loss |
| 4.114 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.123 | fault | read back the rule for host1:eth2 |
| 4.149 | host1-to-host2 | 375 pings lost at one ping every 100 ms, traffic stopped for 38.896 to 39.104 s, reply absent at source, request absent at destination |
| 29.124 | step | Cable loss cleared |
| 29.133 | fault | removed the rule for host1:eth2, 71 packets dropped |
| 43.496 | recovery | full lab state after clearing the rule is pass |
| 48.496 | steps | last step ended |
| 49.378 | state | check after the steps: pass |
| 49.378 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 49.378 | state | Both switches run with spanning tree off. pass |
| 49.378 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.378 | streams | measurement ended; captures wait for final replies |
| 49.895 | stopped | captures and streams stopped |
| 49.918 | switch1 log | script,info networka cable-packet-loss end |
| 49.948 | switch2 log | script,info networka cable-packet-loss end |
| 49.951 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
