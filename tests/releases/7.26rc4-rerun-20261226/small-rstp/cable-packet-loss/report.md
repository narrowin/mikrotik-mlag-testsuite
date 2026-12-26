# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 43 at one ping every 100 ms | at least 4.36803 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 50 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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
- switch1:eth1 · 236 frames (118 from 52:54:00:e4:6e:01, 118 from 52:54:00:fc:a5:01), most in 10 s: 54, from 33.5125 s (Cable loss cleared), most in 1 s: 10 · pass.
- switch2:eth1 · 236 frames (118 from 52:54:00:e4:6e:01, 118 from 52:54:00:fc:a5:01), most in 10 s: 54, from 33.5126 s (Cable loss cleared), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.361 | test | cable-packet-loss started in lab small-mlag-rstp |
| -0.632 | state | lab state before the test, try 1: pass |
| -0.597 | switch1 log | script,info networka cable-packet-loss start |
| -0.561 | switch2 log | script,info networka cable-packet-loss start |
| -0.556 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | Both switches show MLAG connected. pass |
| -0.124 | state | Both switches run RSTP. pass |
| -0.124 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.124 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host3:bond0 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.006 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.002 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.999 | quiet window | clean |
| 3.999 | step | One-way cable loss |
| 4.002 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.007 | fault | read back the rule for host1:eth2 |
| 4.047 | host1-to-host2 | 43 pings lost at one ping every 100 ms, traffic stopped for 4.368 to 40.536 s, request absent at destination |
| 29.008 | step | Cable loss cleared |
| 29.019 | fault | removed the rule for host1:eth2, 62 packets dropped |
| 44.046 | recovery | full lab state after clearing the rule is pass |
| 49.047 | steps | last step ended |
| 50.081 | state | check after the steps: pass |
| 50.081 | state | Both switches show MLAG connected. pass |
| 50.081 | state | Both switches run RSTP. pass |
| 50.081 | state | Both MLAG peers are the RSTP root bridge. pass |
| 50.081 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 50.081 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.081 | streams | measurement ended; captures wait for final replies |
| 50.593 | stopped | captures and streams stopped |
| 50.617 | switch1 log | script,info networka cable-packet-loss end |
| 50.642 | switch2 log | script,info networka cable-packet-loss end |
| 50.645 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
