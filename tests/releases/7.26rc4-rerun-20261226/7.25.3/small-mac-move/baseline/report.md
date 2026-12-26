# PASS — baseline

Check forwarding in both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Steady traffic state** · pass
- Both switch host bonds contain their wired member and use it for LACP forwarding. · pass
- Both switch host bridge ports are forwarding and both peer ports have carrier. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 38 frames (19 from 52:54:00:7b:74:01, 19 from 52:54:00:97:7e:01), most in 10 s: 38, from 0.741111 s (quiet window), most in 1 s: 6 · pass.
- switch2:eth1 · 38 frames (19 from 52:54:00:7b:74:01, 19 from 52:54:00:97:7e:01), most in 10 s: 38, from 0.741118 s (quiet window), most in 1 s: 6 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.281 | test | baseline started in lab small-mlag-mac-move |
| -0.643 | state | lab state before the test, try 1: pass |
| -0.607 | switch1 log | script,info networka baseline start |
| -0.565 | switch2 log | script,info networka baseline start |
| -0.557 | switch log | marker 'networka baseline start' written on switch1, switch2 |
| -0.313 | state | check before the steps: pass |
| -0.313 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.313 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch1:eth1 |
| -0.059 | capture | started at switch2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.818 | quiet window | clean |
| 3.818 | step | Steady traffic |
| 8.192 | state | Steady traffic pass |
| 8.192 | steps | last step ended |
| 9.076 | state | check after the steps: pass |
| 9.076 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 9.076 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 9.076 | streams | measurement ended; captures wait for final replies |
| 9.590 | stopped | captures and streams stopped |
| 9.614 | switch1 log | script,info networka baseline end |
| 9.640 | switch2 log | script,info networka baseline end |
| 9.642 | switch log | marker 'networka baseline end' written on switch1, switch2 |
