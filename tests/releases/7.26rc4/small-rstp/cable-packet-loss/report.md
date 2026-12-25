# FAIL — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

- Step One-way cable loss is fail.
- Step Cable loss cleared is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 222 at one ping every 100 ms | at least 22.984 s | fail |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| One-way cable loss | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 59 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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
| -1.239 | test | cable-packet-loss started in lab small-mlag-rstp |
| -0.604 | state | lab state before the test, try 1: pass |
| -0.577 | switch1 log | script,info networka cable-packet-loss start |
| -0.550 | switch2 log | script,info networka cable-packet-loss start |
| -0.547 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.112 | state | check before the steps: pass |
| -0.112 | state | Both switches show MLAG connected. pass |
| -0.112 | state | Both switches run RSTP. pass |
| -0.112 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.112 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host3:bond0 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.924 | quiet window | clean |
| 3.924 | step | One-way cable loss |
| 3.927 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 3.931 | fault | read back the rule for host1:eth2 |
| 3.949 | host1-to-host2 | 222 pings lost at one ping every 100 ms, traffic stopped for 22.984 to 39.64 s, reply absent at source, request absent at destination |
| 28.931 | step | Cable loss cleared |
| 28.940 | fault | removed the rule for host1:eth2, 101 packets dropped |
| 44.024 | recovery | full lab state after clearing the rule is pass |
| 49.024 | steps | last step ended |
| 50.051 | state | check after the steps: pass |
| 50.051 | state | Both switches show MLAG connected. pass |
| 50.051 | state | Both switches run RSTP. pass |
| 50.051 | state | Both MLAG peers are the RSTP root bridge. pass |
| 50.051 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 50.051 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.051 | streams | measurement ended; captures wait for final replies |
| 50.564 | stopped | captures and streams stopped |
| 50.588 | switch1 log | script,info networka cable-packet-loss end |
| 50.621 | switch2 log | script,info networka cable-packet-loss end |
| 50.624 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
