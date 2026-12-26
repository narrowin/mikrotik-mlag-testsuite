# PASS — cable-delay

Delay traffic leaving host1 on its cable to switch2 while measuring delivery on all four streams.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Delay on host1 cable | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Delay on host1 cable | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host1:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable delay cleared | host2:via-switch1 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Delay on host1 cable** · pass

- host1-to-host2 median ping round trip was 0.278 ms before the delay, 50.263 ms during it, and 0.213 ms after removal.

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
- switch1:eth1 · 68 frames (34 from 52:54:00:2c:cf:01, 34 from 52:54:00:99:1b:01), most in 10 s: 48, from 0.209322 s (quiet window), most in 1 s: 8 · pass.
- switch2:eth1 · 68 frames (34 from 52:54:00:2c:cf:01, 34 from 52:54:00:99:1b:01), most in 10 s: 48, from 0.209328 s (quiet window), most in 1 s: 8 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.283 | test | cable-delay started in lab small-mlag-rstp |
| -0.615 | state | lab state before the test, try 1: pass |
| -0.584 | switch1 log | script,info networka cable-delay start |
| -0.556 | switch2 log | script,info networka cable-delay start |
| -0.550 | switch log | marker 'networka cable-delay start' written on switch1, switch2 |
| -0.120 | state | check before the steps: pass |
| -0.120 | state | Both switches show MLAG connected. pass |
| -0.120 | state | Both switches run RSTP. pass |
| -0.120 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.120 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.120 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:via-switch1 |
| -0.063 | capture | started at host3:bond0 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch2:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.007 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| -0.004 | host1-to-host3 | started from host1:bond0 to host3:bond0 at 10.0.10.3 |
| -0.001 | host2-via-switch1-to-host3 | started from host2:via-switch1 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.101 | quiet window | clean |
| 4.101 | step | Delay on host1 cable |
| 4.155 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 4.164 | fault | read back the rule for host1:eth2 |
| 9.164 | step | Cable delay cleared |
| 9.227 | fault | removed the rule for host1:eth2, 0 packets dropped |
| 9.786 | recovery | full lab state after clearing the rule is pass |
| 12.786 | steps | last step ended |
| 13.815 | state | check after the steps: pass |
| 13.815 | state | Both switches show MLAG connected. pass |
| 13.815 | state | Both switches run RSTP. pass |
| 13.815 | state | Both MLAG peers are the RSTP root bridge. pass |
| 13.815 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 13.815 | state | Both cables of every host are eligible in its LACP bond. pass |
| 13.815 | streams | measurement ended; captures wait for final replies |
| 14.330 | stopped | captures and streams stopped |
| 14.362 | switch1 log | script,info networka cable-delay end |
| 14.400 | switch2 log | script,info networka cable-delay end |
| 14.406 | switch log | marker 'networka cable-delay end' written on switch1, switch2 |
