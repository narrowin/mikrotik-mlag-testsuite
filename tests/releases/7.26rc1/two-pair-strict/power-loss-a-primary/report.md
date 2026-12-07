# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20893 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 92 at one ping every 100 ms | 9.46338 to 9.66758 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 92 at one ping every 100 ms | 9.464 to 9.67198 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.037 s.
- The new boot was detected at +9.766 s, with all lab checks passing at +11.698 s after power-on dispatch, against a 180 s recovery deadline.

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
| -2.170 | test | power-loss-a-primary started in lab two-pair-strict |
| -1.631 | state | lab state before the test, try 1: pass |
| -1.601 | switch-a1 log | script,info networka power-loss-a-primary start |
| -1.574 | switch-a2 log | script,info networka power-loss-a-primary start |
| -1.532 | switch-b1 log | script,info networka power-loss-a-primary start |
| -1.503 | switch-b2 log | script,info networka power-loss-a-primary start |
| -1.502 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.108 | state | check before the steps: pass |
| -0.108 | state | All four switches run RouterOS 7.26rc1. pass |
| -0.108 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.108 | state | All four switches run with spanning tree off. pass |
| -0.108 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.108 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.108 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.108 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.056 | capture | started at host1:bond0 |
| -0.056 | capture | started at host2:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.785 | quiet window | clean |
| 3.786 | step | Baseline |
| 7.786 | step | switch-a1 power lost |
| 8.006 | power | cutting power to switch-a1 |
| 8.010 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.032 | switch-b1 log | interface,info ether3 link down |
| 8.060 | switch-b1 log | interface,info inter-pair link down |
| 8.081 | switch-a2 log | interface,info ether2 link down |
| 8.084 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.381 | power | switch-a1 off and all data cables down |
| 28.381 | step | switch-a1 power restored |
| 28.418 | power | restoring power to switch-a1 |
| 28.631 | switch-b1 log | interface,info inter-pair link up |
| 28.690 | host1-to-host2 | 92 pings lost at one ping every 100 ms, traffic stopped for 9.463 to 9.668 s, request absent at destination |
| 28.706 | host2-to-host1 | 92 pings lost at one ping every 100 ms, traffic stopped for 9.464 to 9.672 s, reply absent at source |
| 29.044 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.081 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.160 | power | switch-a1 running and all data cables up |
| 34.088 | switch-a2 log | bridge,warning "bridge" peer link down |
| 38.783 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:feb2:9100 via rest-api |
| 40.115 | recovery | full lab state after the power loss of switch-a1: pass |
| 56.115 | step | Power recovery |
| 59.116 | steps | last step ended |
| 61.096 | state | check after the steps: pass |
| 61.096 | state | All four switches run RouterOS 7.26rc1. pass |
| 61.096 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.096 | state | All four switches run with spanning tree off. pass |
| 61.096 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 61.096 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 61.096 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.096 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.096 | streams | measurement ended; captures wait for final replies |
| 61.606 | stopped | captures and streams stopped |
| 61.632 | switch-a1 log | script,info networka power-loss-a-primary end |
| 61.655 | switch-a2 log | script,info networka power-loss-a-primary end |
| 61.694 | switch-b1 log | script,info networka power-loss-a-primary end |
| 61.726 | switch-b2 log | script,info networka power-loss-a-primary end |
| 61.727 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
