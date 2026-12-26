# PASS — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 25 at one ping every 100 ms | 2.49602 to 2.70304 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 3 at one ping every 100 ms | 0.208018 to 0.416022 s | pass |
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
- switch1:eth1 · 234 frames (117 from 52:54:00:37:ac:01, 117 from 52:54:00:71:6e:01), most in 10 s: 56, from 5.44103 s (One-way cable loss), most in 1 s: 12 · pass.
- switch2:eth1 · 234 frames (117 from 52:54:00:37:ac:01, 117 from 52:54:00:71:6e:01), most in 10 s: 56, from 5.44104 s (One-way cable loss), most in 1 s: 12 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.120 | test | cable-packet-loss started in lab small-strict |
| -0.513 | state | lab state before the test, try 1: pass |
| -0.483 | switch1 log | script,info networka cable-packet-loss start |
| -0.453 | switch2 log | script,info networka cable-packet-loss start |
| -0.447 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Both switches show MLAG connected. pass |
| -0.117 | state | Both switches run with spanning tree off. pass |
| -0.117 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.117 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.951 | quiet window | clean |
| 3.952 | step | One-way cable loss |
| 3.954 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 3.959 | fault | read back the rule for host1:eth2 |
| 4.047 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.703 s, request absent at destination |
| 6.275 | switch2 log | interface,info host1 link down |
| 28.959 | step | Cable loss cleared |
| 28.968 | fault | removed the rule for host1:eth2, 43 packets dropped |
| 42.575 | switch2 log | interface,info host1 link up |
| 42.631 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 43.431 | recovery | full lab state after clearing the rule is pass |
| 48.431 | steps | last step ended |
| 49.374 | state | check after the steps: pass |
| 49.374 | state | Both switches show MLAG connected. pass |
| 49.374 | state | Both switches run with spanning tree off. pass |
| 49.374 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 49.374 | state | Both cables of every host are eligible in its LACP bond. pass |
| 49.374 | streams | measurement ended; captures wait for final replies |
| 49.883 | stopped | captures and streams stopped |
| 49.912 | switch1 log | script,info networka cable-packet-loss end |
| 49.942 | switch2 log | script,info networka cable-packet-loss end |
| 49.943 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
