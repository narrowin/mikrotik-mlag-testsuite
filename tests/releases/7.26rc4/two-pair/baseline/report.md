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

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.223 | test | baseline started in lab two-pair |
| -0.561 | state | lab state before the test, try 1: pass |
| -0.529 | switch-a1 log | script,info networka baseline start |
| -0.487 | switch-a2 log | script,info networka baseline start |
| -0.455 | switch-b1 log | script,info networka baseline start |
| -0.425 | switch-b2 log | script,info networka baseline start |
| -0.419 | switch log | marker 'networka baseline start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.163 | state | check before the steps: pass |
| -0.163 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.163 | state | All four switches run with spanning tree off. pass |
| -0.163 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.163 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.163 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.875 | quiet window | clean |
| 3.875 | step | Steady traffic |
| 8.100 | state | Steady traffic pass |
| 8.100 | steps | last step ended |
| 8.980 | state | check after the steps: pass |
| 8.980 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 8.980 | state | All four switches run with spanning tree off. pass |
| 8.980 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 8.980 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 8.980 | state | Both cables of every host are eligible in its LACP bond. pass |
| 8.980 | streams | measurement ended; captures wait for final replies |
| 9.493 | stopped | captures and streams stopped |
| 9.521 | switch-a1 log | script,info networka baseline end |
| 9.560 | switch-a2 log | script,info networka baseline end |
| 9.609 | switch-b1 log | script,info networka baseline end |
| 9.653 | switch-b2 log | script,info networka baseline end |
| 9.654 | switch log | marker 'networka baseline end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
