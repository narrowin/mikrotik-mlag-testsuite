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
| -7.354 | test | baseline started in lab two-pair |
| -6.718 | state | lab state before the test, try 1: fail |
| -1.472 | state | lab state before the test, try 2: pass |
| -1.440 | switch-a1 log | script,info networka baseline start |
| -1.410 | switch-a2 log | script,info networka baseline start |
| -1.385 | switch-b1 log | script,info networka baseline start |
| -1.354 | switch-b2 log | script,info networka baseline start |
| -1.350 | switch log | marker 'networka baseline start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.166 | state | check before the steps: pass |
| -0.166 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.166 | state | All four switches run with spanning tree off. pass |
| -0.166 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.166 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.166 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.867 | quiet window | clean |
| 3.867 | step | Steady traffic |
| 8.618 | state | Steady traffic pass |
| 8.618 | steps | last step ended |
| 10.342 | state | check after the steps: pass |
| 10.342 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 10.342 | state | All four switches run with spanning tree off. pass |
| 10.342 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 10.342 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 10.342 | state | Both cables of every host are eligible in its LACP bond. pass |
| 10.342 | streams | measurement ended; captures wait for final replies |
| 10.854 | stopped | captures and streams stopped |
| 10.876 | switch-a1 log | script,info networka baseline end |
| 10.915 | switch-a2 log | script,info networka baseline end |
| 10.953 | switch-b1 log | script,info networka baseline end |
| 10.996 | switch-b2 log | script,info networka baseline end |
| 10.997 | switch log | marker 'networka baseline end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
