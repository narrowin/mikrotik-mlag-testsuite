# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 54 at one ping every 100 ms | at least 5.512 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 49 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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
- switch1:eth1 · 236 frames (118 from 52:54:00:24:49:01, 118 from 52:54:00:ed:a6:01), most in 10 s: 52, from 9.35253 s (One-way cable loss), most in 1 s: 10 · pass.
- switch2:eth1 · 236 frames (118 from 52:54:00:24:49:01, 118 from 52:54:00:ed:a6:01), most in 10 s: 52, from 9.35254 s (One-way cable loss), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.007 | test | cable-packet-loss started in lab small-mlag |
| -0.459 | state | lab state before the test, try 1: pass |
| -0.421 | switch1 log | script,info networka cable-packet-loss start |
| -0.384 | switch2 log | script,info networka cable-packet-loss start |
| -0.383 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both switches show MLAG connected. pass |
| -0.121 | state | Both switches run with spanning tree off. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.065 | capture | started at host1:bond0 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:via-switch1 |
| -0.065 | capture | started at host3:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.130 | quiet window | clean |
| 4.131 | step | One-way cable loss |
| 4.133 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.137 | fault | read back the rule for host1:eth2 |
| 4.151 | host1-to-host2 | 54 pings lost at one ping every 100 ms, traffic stopped for 5.512 to 40.624 s, request absent at destination |
| 29.138 | step | Cable loss cleared |
| 29.147 | fault | removed the rule for host1:eth2, 73 packets dropped |
| 44.195 | recovery | full lab state after clearing the rule is pass |
| 49.195 | steps | last step ended |
| 50.070 | state | check after the steps: pass |
| 50.070 | state | Both switches show MLAG connected. pass |
| 50.070 | state | Both switches run with spanning tree off. pass |
| 50.070 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.070 | streams | measurement ended; captures wait for final replies |
| 50.583 | stopped | captures and streams stopped |
| 50.625 | switch1 log | script,info networka cable-packet-loss end |
| 50.657 | switch2 log | script,info networka cable-packet-loss end |
| 50.659 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
