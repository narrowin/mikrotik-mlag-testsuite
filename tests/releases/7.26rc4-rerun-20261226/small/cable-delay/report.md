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

- host1-to-host2 median ping round trip was 0.292 ms before the delay, 50.258 ms during it, and 0.266 ms after removal.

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
- switch1:eth1 · 62 frames (31 from 52:54:00:44:29:01, 31 from 52:54:00:9d:dd:01), most in 10 s: 46, from 0.325714 s (quiet window), most in 1 s: 10 · pass.
- switch2:eth1 · 62 frames (31 from 52:54:00:44:29:01, 31 from 52:54:00:9d:dd:01), most in 10 s: 46, from 0.325738 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.006 | test | cable-delay started in lab small-mlag |
| -0.438 | state | lab state before the test, try 1: pass |
| -0.412 | switch1 log | script,info networka cable-delay start |
| -0.377 | switch2 log | script,info networka cable-delay start |
| -0.368 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | Both switches show MLAG connected. pass |
| -0.116 | state | Both switches run with spanning tree off. pass |
| -0.116 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host3:bond0 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.004 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.973 | quiet window | clean |
| 3.973 | step | Delay on host1 cable |
| 4.122 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.131 | fault | read back the rule for host1:eth2 |
| 9.131 | step | Cable delay cleared |
| 9.143 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.568 | recovery | full lab state after clearing the rule is pass |
| 12.568 | steps | last step ended |
| 13.400 | state | check after the steps: pass |
| 13.400 | state | Both switches show MLAG connected. pass |
| 13.400 | state | Both switches run with spanning tree off. pass |
| 13.400 | state | Both cables of every host are eligible in its LACP bond. pass |
| 13.400 | streams | measurement ended; captures wait for final replies |
| 13.915 | stopped | captures and streams stopped |
| 13.945 | switch1 log | script,info networka cable-delay end |
| 13.971 | switch2 log | script,info networka cable-delay end |
| 13.972 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
