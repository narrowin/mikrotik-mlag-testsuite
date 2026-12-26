# PASS — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 32 at one ping every 100 ms | 3.224 to 3.43202 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 4 at one ping every 100 ms | 0.312038 to 0.520016 s | pass |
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
- switch1:eth1 · 224 frames (112 from 52:54:00:09:e8:01, 112 from 52:54:00:e7:5d:01), most in 10 s: 50, from 14.6047 s (One-way cable loss), most in 1 s: 10 · pass.
- switch2:eth1 · 224 frames (112 from 52:54:00:09:e8:01, 112 from 52:54:00:e7:5d:01), most in 10 s: 50, from 14.6047 s (One-way cable loss), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.149 | test | cable-packet-loss started in lab small-strict |
| -0.536 | state | lab state before the test, try 1: pass |
| -0.505 | switch1 log | script,info networka cable-packet-loss start |
| -0.469 | switch2 log | script,info networka cable-packet-loss start |
| -0.461 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.119 | state | check before the steps: pass |
| -0.119 | state | Both switches show MLAG connected. pass |
| -0.119 | state | Both switches run with spanning tree off. pass |
| -0.119 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.119 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:via-switch1 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.005 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.034 | quiet window | clean |
| 4.034 | step | One-way cable loss |
| 4.037 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.041 | fault | read back the rule for host1:eth2 |
| 4.047 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 7.053 | switch2 log | interface,info host1 link down |
| 29.041 | step | Cable loss cleared |
| 29.050 | fault | removed the rule for host1:eth2, 51 packets dropped |
| 43.353 | switch2 log | interface,info host1 link up |
| 43.359 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 44.142 | recovery | full lab state after clearing the rule is pass |
| 49.143 | steps | last step ended |
| 50.084 | state | check after the steps: pass |
| 50.084 | state | Both switches show MLAG connected. pass |
| 50.084 | state | Both switches run with spanning tree off. pass |
| 50.084 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 50.084 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.085 | streams | measurement ended; captures wait for final replies |
| 50.598 | stopped | captures and streams stopped |
| 50.636 | switch1 log | script,info networka cable-packet-loss end |
| 50.679 | switch2 log | script,info networka cable-packet-loss end |
| 50.683 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
