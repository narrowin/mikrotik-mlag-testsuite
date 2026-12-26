# PASS — baseline

Check forwarding in both directions on the host bonds.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Steady traffic state** · pass
- Both switch host bonds contain their wired member and use it for LACP forwarding. · pass
- Both switch host bridge ports are forwarding and both peer ports have carrier. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Steady traffic

**pass**
- host1-to-host2 requests at host1:eth1 · 42 of 42 delivered pings.
- host1-to-host2 requests at host2:eth1 · 42 of 42 delivered pings.
- host1-to-host2 replies at host1:eth1 · 42 of 42 delivered pings.
- host1-to-host2 replies at host2:eth1 · 42 of 42 delivered pings.
- host2-to-host1 requests at host1:eth1 · 42 of 42 delivered pings.
- host2-to-host1 requests at host2:eth1 · 42 of 42 delivered pings.
- host2-to-host1 replies at host1:eth1 · 42 of 42 delivered pings.
- host2-to-host1 replies at host2:eth1 · 42 of 42 delivered pings.
- host1-via-switch2-to-host2 requests at host1:eth2 · 42 of 42 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 42 of 42 delivered pings.
- host1-via-switch2-to-host2 replies at host1:eth2 · 42 of 42 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 42 of 42 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 42 frames (21 from 52:54:00:eb:01:01, 21 from 52:54:00:f0:f5:01), most in 10 s: 42, from 0.01758 s (quiet window), most in 1 s: 6 · pass.
- switch2:eth1 · 42 frames (21 from 52:54:00:eb:01:01, 21 from 52:54:00:f0:f5:01), most in 10 s: 42, from 0.017572 s (quiet window), most in 1 s: 6 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.079 | test | baseline started in lab small-mlag-mac-move |
| -0.552 | state | lab state before the test, try 1: pass |
| -0.512 | switch1 log | script,info networka baseline start |
| -0.471 | switch2 log | script,info networka baseline start |
| -0.466 | switch log | marker 'networka baseline start' written on switch1, switch2 |
| -0.216 | state | check before the steps: pass |
| -0.216 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.216 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-switch2 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch1:eth1 |
| -0.061 | capture | started at switch2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.958 | quiet window | clean |
| 3.959 | step | Steady traffic |
| 8.339 | state | Steady traffic pass |
| 8.339 | steps | last step ended |
| 9.222 | state | check after the steps: pass |
| 9.222 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 9.222 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 9.222 | streams | measurement ended; captures wait for final replies |
| 9.733 | stopped | captures and streams stopped |
| 9.759 | switch1 log | script,info networka baseline end |
| 9.798 | switch2 log | script,info networka baseline end |
| 9.804 | switch log | marker 'networka baseline end' written on switch1, switch2 |
