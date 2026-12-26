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
- host1-to-host2 requests at host1:eth1 · 41 of 41 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 41 of 41 delivered pings.
- host1-to-host2 requests at host2:eth1 · 41 of 41 delivered pings.
- host1-to-host2 replies at host1:eth1 · 41 of 41 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 41 of 41 delivered pings.
- host1-to-host2 replies at host2:eth1 · 41 of 41 delivered pings.
- host2-to-host1 requests at host1:eth1 · 41 of 41 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 41 of 41 delivered pings.
- host2-to-host1 requests at host2:eth1 · 41 of 41 delivered pings.
- host2-to-host1 replies at host1:eth1 · 41 of 41 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 41 of 41 delivered pings.
- host2-to-host1 replies at host2:eth1 · 41 of 41 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 41 of 41 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 41 of 41 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 41 of 41 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 41 of 41 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 41 of 41 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 41 of 41 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 48 frames (24 from 52:54:00:8c:54:01, 24 from 52:54:00:c5:10:01), most in 10 s: 48, from 0.175224 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 48 frames (24 from 52:54:00:8c:54:01, 24 from 52:54:00:c5:10:01), most in 10 s: 48, from 0.175219 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 48 frames (24 from 52:54:00:b7:47:01, 24 from 52:54:00:f9:ee:01), most in 10 s: 48, from 0.079687 s (quiet window), most in 1 s: 8 · pass.
- switch-b2:eth1 · 48 frames (24 from 52:54:00:b7:47:01, 24 from 52:54:00:f9:ee:01), most in 10 s: 48, from 0.079688 s (quiet window), most in 1 s: 8 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.225 | test | baseline started in lab two-pair-strict |
| -0.579 | state | lab state before the test, try 1: pass |
| -0.553 | switch-a1 log | script,info networka baseline start |
| -0.513 | switch-a2 log | script,info networka baseline start |
| -0.475 | switch-b1 log | script,info networka baseline start |
| -0.437 | switch-b2 log | script,info networka baseline start |
| -0.433 | switch log | marker 'networka baseline start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.166 | state | check before the steps: pass |
| -0.166 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.166 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.166 | state | All four switches run with spanning tree off. pass |
| -0.166 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.166 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.166 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.166 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host1:eth1 |
| -0.059 | capture | started at host1:eth2 |
| -0.059 | capture | started at host1:via-secondaries |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-a2:eth2 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.902 | quiet window | clean |
| 3.902 | step | Steady traffic |
| 8.123 | state | Steady traffic pass |
| 8.123 | steps | last step ended |
| 8.990 | state | check after the steps: pass |
| 8.990 | state | All four switches run RouterOS 7.26rc4. pass |
| 8.990 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 8.990 | state | All four switches run with spanning tree off. pass |
| 8.990 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 8.990 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 8.990 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 8.990 | state | Both cables of every host are eligible in its LACP bond. pass |
| 8.990 | streams | measurement ended; captures wait for final replies |
| 9.507 | stopped | captures and streams stopped |
| 9.532 | switch-a1 log | script,info networka baseline end |
| 9.571 | switch-a2 log | script,info networka baseline end |
| 9.597 | switch-b1 log | script,info networka baseline end |
| 9.636 | switch-b2 log | script,info networka baseline end |
| 9.643 | switch log | marker 'networka baseline end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
