# PASS — baseline

Check forwarding in both directions between the hosts across both MLAG pairs. Both host streams cross the inter-pair bond.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Steady traffic state** · pass
- Every host bond member on the switches is synchronized, collecting and distributing. · pass
- The inter-pair bond and the host bond are forwarding bridge ports on all four switches. · pass

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 40 frames (20 from 52:54:00:28:ee:01, 20 from 52:54:00:5e:fa:01), most in 10 s: 40, from 0.457581 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 40 frames (20 from 52:54:00:28:ee:01, 20 from 52:54:00:5e:fa:01), most in 10 s: 40, from 0.457573 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 44 frames (22 from 52:54:00:0b:75:01, 22 from 52:54:00:31:19:01), most in 10 s: 44, from 0.386463 s (quiet window), most in 1 s: 10 · pass.
- switch-b2:eth1 · 44 frames (22 from 52:54:00:0b:75:01, 22 from 52:54:00:31:19:01), most in 10 s: 44, from 0.386455 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.119 | test | baseline started in lab two-pair |
| -0.534 | state | lab state before the test, try 1: pass |
| -0.510 | switch-a1 log | script,info networka baseline start |
| -0.483 | switch-a2 log | script,info networka baseline start |
| -0.458 | switch-b1 log | script,info networka baseline start |
| -0.424 | switch-b2 log | script,info networka baseline start |
| -0.418 | switch log | marker 'networka baseline start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.164 | state | check before the steps: pass |
| -0.164 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.164 | state | All four switches run with spanning tree off. pass |
| -0.164 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.164 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.164 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.832 | quiet window | clean |
| 3.832 | step | Steady traffic |
| 8.053 | state | Steady traffic pass |
| 8.053 | steps | last step ended |
| 8.929 | state | check after the steps: pass |
| 8.929 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 8.929 | state | All four switches run with spanning tree off. pass |
| 8.929 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 8.929 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 8.929 | state | Both cables of every host are eligible in its LACP bond. pass |
| 8.929 | streams | measurement ended; captures wait for final replies |
| 9.441 | stopped | captures and streams stopped |
| 9.476 | switch-a1 log | script,info networka baseline end |
| 9.524 | switch-a2 log | script,info networka baseline end |
| 9.548 | switch-b1 log | script,info networka baseline end |
| 9.570 | switch-b2 log | script,info networka baseline end |
| 9.573 | switch log | marker 'networka baseline end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
