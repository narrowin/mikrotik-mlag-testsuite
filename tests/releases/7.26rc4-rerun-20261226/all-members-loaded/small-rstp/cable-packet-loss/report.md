# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 320 at one ping every 100 ms | 33.176 to 40.6563 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 320 at one ping every 100 ms | at least 33.176 s | fail |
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
- switch1:eth1 · 240 frames (120 from 52:54:00:2c:cf:01, 120 from 52:54:00:99:1b:01), most in 10 s: 56, from 18.6845 s (One-way cable loss), most in 1 s: 12 · pass.
- switch2:eth1 · 240 frames (120 from 52:54:00:2c:cf:01, 120 from 52:54:00:99:1b:01), most in 10 s: 56, from 18.6845 s (One-way cable loss), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.252 | test | cable-packet-loss started in lab small-mlag-rstp |
| -0.588 | state | lab state before the test, try 1: pass |
| -0.555 | switch1 log | script,info networka cable-packet-loss start |
| -0.520 | switch2 log | script,info networka cable-packet-loss start |
| -0.518 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Both switches show MLAG connected. pass |
| -0.119 | state | Both switches run RSTP. pass |
| -0.119 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.119 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:via-switch1 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.065 | quiet window | clean |
| 4.065 | step | One-way cable loss |
| 4.068 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.072 | fault | read back the rule for host1:eth2 |
| 4.149 | host1-to-host2 | 320 pings lost at one ping every 100 ms, traffic stopped for 33.176 to 40.656 s, reply absent at destination, reply absent at source, request absent at destination |
| 29.072 | step | Cable loss cleared |
| 29.082 | fault | removed the rule for host1:eth2, 81 packets dropped |
| 44.515 | recovery | full lab state after clearing the rule is pass |
| 49.516 | steps | last step ended |
| 50.536 | state | check after the steps: pass |
| 50.536 | state | Both switches show MLAG connected. pass |
| 50.536 | state | Both switches run RSTP. pass |
| 50.536 | state | Both MLAG peers are the RSTP root bridge. pass |
| 50.536 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 50.536 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.536 | streams | measurement ended; captures wait for final replies |
| 51.049 | stopped | captures and streams stopped |
| 51.081 | switch1 log | script,info networka cable-packet-loss end |
| 51.106 | switch2 log | script,info networka cable-packet-loss end |
| 51.109 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
