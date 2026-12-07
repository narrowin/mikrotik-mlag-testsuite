# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207244 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208005 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 176 at one ping every 100 ms | 18.2 to 18.4118 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 177 at one ping every 100 ms | 18.304 to 18.511 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.041 s.
- The new boot was detected at +24.033 s, with all lab checks passing at +26.056 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.205 | test | power-loss-b-primary started in lab two-pair-strict |
| -1.679 | state | lab state before the test, try 1: pass |
| -1.652 | switch-a1 log | script,info networka power-loss-b-primary start |
| -1.623 | switch-a2 log | script,info networka power-loss-b-primary start |
| -1.572 | switch-b1 log | script,info networka power-loss-b-primary start |
| -1.532 | switch-b2 log | script,info networka power-loss-b-primary start |
| -1.523 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.108 | state | check before the steps: pass |
| -0.108 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.108 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.108 | state | All four switches run with spanning tree off. pass |
| -0.108 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.108 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.108 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.108 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.057 | capture | started at host1:bond0 |
| -0.057 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.802 | quiet window | clean |
| 3.802 | step | Baseline |
| 7.802 | step | switch-b1 power lost |
| 8.027 | power | cutting power to switch-b1 |
| 8.105 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 8.112 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.137 | switch-a1 log | interface,info inter-pair link down |
| 8.391 | power | switch-b1 off and all data cables down |
| 8.890 | switch-b2 log | interface,info ether2 link down |
| 8.892 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.985 | switch-a1 log | interface,info ether3 link down |
| 28.392 | step | switch-b1 power restored |
| 28.432 | power | restoring power to switch-b1 |
| 28.596 | switch-a1 log | interface,info inter-pair link up |
| 28.603 | host2-to-host1 | 177 pings lost at one ping every 100 ms, traffic stopped for 18.304 to 18.511 s, request absent at destination |
| 28.699 | host1-to-host2 | 176 pings lost at one ping every 100 ms, traffic stopped for 18.2 to 18.412 s, reply absent at source |
| 28.912 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.000 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.173 | power | switch-b1 running and all data cables up |
| 33.919 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.921 | switch-b2 log | bridge,warning "bridge" peer link down |
| 52.135 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe14:b300 via rest-api |
| 54.489 | recovery | full lab state after the power loss of switch-b1: pass |
| 70.489 | step | Power recovery |
| 73.489 | steps | last step ended |
| 75.495 | state | check after the steps: pass |
| 75.495 | state | All four switches run RouterOS 7.26rc1. pass |
| 75.495 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 75.495 | state | All four switches run with spanning tree off. pass |
| 75.495 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 75.495 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 75.495 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 75.495 | state | Both cables of every host are eligible in its LACP bond. pass |
| 75.495 | streams | measurement ended; captures wait for final replies |
| 76.006 | stopped | captures and streams stopped |
| 76.035 | switch-a1 log | script,info networka power-loss-b-primary end |
| 76.069 | switch-a2 log | script,info networka power-loss-b-primary end |
| 76.110 | switch-b1 log | script,info networka power-loss-b-primary end |
| 76.150 | switch-b2 log | script,info networka power-loss-b-primary end |
| 76.156 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
