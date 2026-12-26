# PASS — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.213099 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.212678 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.038 s.
- The new boot was detected at +10.797 s, with all lab checks passing at +12.842 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · the test stops its switch, so it is not captured.
- switch-a2:eth1 · 197 frames (96 from 52:54:00:10:6b:01, 101 from 52:54:00:2e:b7:01), most in 10 s: 72, from 35.5827 s (switch-a1 power restored), most in 1 s: 34 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 284 frames (142 from 52:54:00:4c:21:01, 142 from 52:54:00:bc:63:01), most in 10 s: 56, from 2.50313 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 284 frames (142 from 52:54:00:4c:21:01, 142 from 52:54:00:bc:63:01), most in 10 s: 56, from 2.50314 s (quiet window), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.656827 to 61.8383 s, switch-a2 -0.633276 to 61.8785 s, switch-b1 -0.602637 to 61.9171 s, switch-b2 -0.57044 to 61.9675 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.348 | test | power-loss-a-primary started in lab two-pair-strict-min-links-1 |
| -0.688 | state | lab state before the test, try 1: pass |
| -0.657 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.633 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.603 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.570 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.567 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.313 | state | check before the steps: pass |
| -0.313 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.313 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.313 | state | All four switches run with spanning tree off. pass |
| -0.313 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.313 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.313 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.313 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.862 | quiet window | clean |
| 3.862 | step | Baseline |
| 7.862 | step | switch-a1 power lost |
| 8.157 | power | cutting power to switch-a1 |
| 8.177 | switch-b1 log | interface,info inter-pair link down |
| 8.216 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, reply absent at source |
| 8.217 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.213 s, request absent at destination |
| 8.531 | power | switch-a1 off and all data cables down |
| 8.562 | switch-a2 log | interface,info ether2 link down |
| 8.564 | switch-a2 log | bridge,warning "bridge" peer link down |
| 9.073 | switch-b1 log | interface,info ether3 link down |
| 28.531 | step | switch-a1 power restored |
| 28.569 | power | restoring power to switch-a1 |
| 29.067 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.336 | power | switch-a1 running and all data cables up |
| 29.581 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.589 | switch-a2 log | bridge,warning "bridge" peer link down |
| 37.438 | switch-b1 log | interface,info inter-pair link up |
| 41.411 | recovery | full lab state after the power loss of switch-a1: pass |
| 57.411 | step | Power recovery |
| 60.411 | steps | last step ended |
| 61.286 | state | check after the steps: pass |
| 61.286 | state | All four switches run RouterOS 7.26rc4. pass |
| 61.286 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.286 | state | All four switches run with spanning tree off. pass |
| 61.286 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 61.286 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 61.286 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.286 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.286 | streams | measurement ended; captures wait for final replies |
| 61.799 | stopped | captures and streams stopped |
| 61.838 | switch-a1 log | script,info networka power-loss-a-primary end |
| 61.878 | switch-a2 log | script,info networka power-loss-a-primary end |
| 61.917 | switch-b1 log | script,info networka power-loss-a-primary end |
| 61.968 | switch-b2 log | script,info networka power-loss-a-primary end |
| 61.970 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
