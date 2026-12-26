# PASS — cable-delay

Delay traffic leaving host1 on its cable to switch2 while measuring delivery on all three streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Delay on host1 cable | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Delay on host1 cable** · pass

- host1-to-host2 median ping round trip was 0.247 ms before the delay, 50.336 ms during it, and 0.236 ms after removal.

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
- switch1:eth1 · 64 frames (32 from 52:54:00:22:84:01, 32 from 52:54:00:c8:f3:01), most in 10 s: 50, from 3.49755 s (quiet window), most in 1 s: 10 · pass.
- switch2:eth1 · 64 frames (32 from 52:54:00:22:84:01, 32 from 52:54:00:c8:f3:01), most in 10 s: 50, from 3.49755 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.284 | test | cable-delay started in lab small-mlag-rstp |
| -0.619 | state | lab state before the test, try 1: pass |
| -0.587 | switch1 log | script,info networka cable-delay start |
| -0.549 | switch2 log | script,info networka cable-delay start |
| -0.543 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both switches show MLAG connected. pass |
| -0.114 | state | Both switches run RSTP. pass |
| -0.114 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.114 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host3:bond0 |
| -0.058 | capture | started at switch1:eth1 |
| -0.058 | capture | started at switch2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.003 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.906 | quiet window | clean |
| 3.906 | step | Delay on host1 cable |
| 3.953 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 3.961 | fault | read back the rule for host1:eth2 |
| 8.961 | step | Cable delay cleared |
| 8.972 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.533 | recovery | full lab state after clearing the rule is pass |
| 12.533 | steps | last step ended |
| 13.543 | state | check after the steps: pass |
| 13.543 | state | Both switches show MLAG connected. pass |
| 13.543 | state | Both switches run RSTP. pass |
| 13.543 | state | Both MLAG peers are the RSTP root bridge. pass |
| 13.543 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 13.543 | state | Both cables of every host are eligible in its LACP bond. pass |
| 13.543 | streams | measurement ended; captures wait for final replies |
| 14.063 | stopped | captures and streams stopped |
| 14.101 | switch1 log | script,info networka cable-delay end |
| 14.133 | switch2 log | script,info networka cable-delay end |
| 14.139 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
