# PASS — baseline

Check forwarding in both directions between the hosts across both MLAG pairs. Two host streams cross the MLAG primaries and one the MLAG secondaries.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Steady traffic state** · pass
- Every host bond member on the switches is synchronized, collecting and distributing. · pass
- The inter-pair bond and the host bond are forwarding bridge ports on all four switches. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Steady traffic

**pass**
- host1-to-host2 requests at host1:eth1 · 40 of 40 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 requests at host2:eth1 · 40 of 40 delivered pings.
- host1-to-host2 replies at host1:eth1 · 40 of 40 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 replies at host2:eth1 · 40 of 40 delivered pings.
- host2-to-host1 requests at host1:eth1 · 40 of 40 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 40 of 40 delivered pings.
- host2-to-host1 requests at host2:eth1 · 40 of 40 delivered pings.
- host2-to-host1 replies at host1:eth1 · 40 of 40 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 40 of 40 delivered pings.
- host2-to-host1 replies at host2:eth1 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 40 of 40 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 48 frames (24 from 52:54:00:5e:2c:01, 24 from 52:54:00:d0:78:01), most in 10 s: 48, from 0.464613 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 48 frames (24 from 52:54:00:5e:2c:01, 24 from 52:54:00:d0:78:01), most in 10 s: 48, from 0.464621 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 44 frames (22 from 52:54:00:07:75:01, 22 from 52:54:00:38:e3:01), most in 10 s: 44, from 0.584401 s (quiet window), most in 1 s: 10 · pass.
- switch-b2:eth1 · 44 frames (22 from 52:54:00:07:75:01, 22 from 52:54:00:38:e3:01), most in 10 s: 44, from 0.584379 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.090 | test | baseline started in lab two-pair |
| -0.534 | state | lab state before the test, try 1: pass |
| -0.509 | switch-a1 log | script,info networka baseline start |
| -0.480 | switch-a2 log | script,info networka baseline start |
| -0.447 | switch-b1 log | script,info networka baseline start |
| -0.419 | switch-b2 log | script,info networka baseline start |
| -0.419 | switch log | marker 'networka baseline start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.168 | state | check before the steps: pass |
| -0.168 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.168 | state | All four switches run with spanning tree off. pass |
| -0.168 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.168 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.168 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.889 | quiet window | clean |
| 3.889 | step | Steady traffic |
| 8.108 | state | Steady traffic pass |
| 8.108 | steps | last step ended |
| 8.991 | state | check after the steps: pass |
| 8.991 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 8.991 | state | All four switches run with spanning tree off. pass |
| 8.991 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 8.991 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 8.991 | state | Both cables of every host are eligible in its LACP bond. pass |
| 8.991 | streams | measurement ended; captures wait for final replies |
| 9.505 | stopped | captures and streams stopped |
| 9.533 | switch-a1 log | script,info networka baseline end |
| 9.572 | switch-a2 log | script,info networka baseline end |
| 9.605 | switch-b1 log | script,info networka baseline end |
| 9.637 | switch-b2 log | script,info networka baseline end |
| 9.640 | switch log | marker 'networka baseline end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
