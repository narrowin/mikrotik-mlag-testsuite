# PASS — baseline

Check forwarding in both directions between host1 behind the access switch and host2 on its MLAG bond. Check that flooded probes reach host1 once.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Steady traffic state** · pass
- Both MLAG bonds on both peers contain their wired bond member and use it for LACP forwarding. · pass
- Both MLAG bond bridge ports are forwarding on both peers and both peer ports have carrier. · pass

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 50 frames (25 from 52:54:00:b7:60:01, 25 from 52:54:00:ba:9e:01), most in 10 s: 48, from 0.044267 s (quiet window), most in 1 s: 8 · pass.
- switch2:eth1 · 50 frames (25 from 52:54:00:b7:60:01, 25 from 52:54:00:ba:9e:01), most in 10 s: 48, from 0.044276 s (quiet window), most in 1 s: 8 · pass.

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 95 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.
- host2:bond0 → 10.110.0.99 · 95 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:eth1 once.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.990 | test | baseline started in lab medium-mlag |
| -0.471 | state | lab state before the test, try 1: pass |
| -0.442 | access-switch log | script,info networka baseline start |
| -0.410 | switch1 log | script,info networka baseline start |
| -0.378 | switch2 log | script,info networka baseline start |
| -0.372 | switch log | marker 'networka baseline start' written on access-switch, switch1, switch2 |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.136 | state | All three switches run with spanning tree off. pass |
| -0.136 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.136 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.116 | capture | started at host1:eth1 |
| -0.066 | capture | started at host1:via-switch1 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at host2:eth1 |
| -0.066 | capture | started at host2:eth2 |
| -0.066 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.009 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.676 | quiet window | clean |
| 4.676 | step | Steady traffic |
| 9.061 | state | Steady traffic pass |
| 9.061 | steps | last step ended |
| 9.934 | state | check after the steps: pass |
| 9.934 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 9.934 | state | All three switches run with spanning tree off. pass |
| 9.934 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 9.934 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 9.935 | streams | measurement ended; captures wait for final replies |
| 10.447 | stopped | captures and streams stopped |
| 10.478 | access-switch log | script,info networka baseline end |
| 10.511 | switch1 log | script,info networka baseline end |
| 10.546 | switch2 log | script,info networka baseline end |
| 10.556 | switch log | marker 'networka baseline end' written on access-switch, switch1, switch2 |
