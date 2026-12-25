# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207015 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209006 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 98 at one ping every 100 ms | 10.088 to 10.2987 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 98 at one ping every 100 ms | 10.087 to 10.296 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.068 s.
- The new boot was detected at +16.073 s, with all lab checks passing at +18.141 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.178 | test | power-loss-b-primary started in lab two-pair-strict |
| -0.534 | state | lab state before the test, try 1: pass |
| -0.502 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.461 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.427 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.389 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.383 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.873 | quiet window | clean |
| 3.874 | step | Baseline |
| 7.874 | step | switch-b1 power lost |
| 8.195 | power | cutting power to switch-b1 |
| 8.215 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination |
| 8.216 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.242 | switch-a1 log | interface,info inter-pair link down |
| 8.330 | switch-b2 log | interface,info ether2 link down |
| 8.333 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.631 | power | switch-b1 off and all data cables down |
| 8.823 | switch-a1 log | interface,info ether3 link down |
| 28.631 | step | switch-b1 power restored |
| 28.699 | power | restoring power to switch-b1 |
| 28.922 | switch-a1 log | interface,info inter-pair link up |
| 28.984 | host2-to-host1 | 98 pings lost at one ping every 100 ms, traffic stopped for 10.087 to 10.296 s, request absent at destination |
| 29.007 | host1-to-host2 | 98 pings lost at one ping every 100 ms, traffic stopped for 10.088 to 10.299 s, reply absent at source |
| 29.340 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.539 | power | switch-b1 running and all data cables up |
| 29.828 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.338 | switch-b2 log | bridge,warning "bridge" peer link down |
| 46.840 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.840 | step | Power recovery |
| 65.840 | steps | last step ended |
| 66.723 | state | check after the steps: pass |
| 66.723 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.723 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.723 | state | All four switches run with spanning tree off. pass |
| 66.723 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.723 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.723 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.723 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.723 | streams | measurement ended; captures wait for final replies |
| 67.234 | stopped | captures and streams stopped |
| 67.269 | switch-a1 log | script,info networka power-loss-b-primary end |
| 67.317 | switch-a2 log | script,info networka power-loss-b-primary end |
| 67.344 | switch-b1 log | script,info networka power-loss-b-primary end |
| 67.370 | switch-b2 log | script,info networka power-loss-b-primary end |
| 67.385 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
