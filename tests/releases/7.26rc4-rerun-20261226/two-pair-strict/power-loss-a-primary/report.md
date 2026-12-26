# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 93 at one ping every 100 ms | 9.57111 to 9.77602 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 93 at one ping every 100 ms | 9.56802 to 9.77499 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.050 s.
- The new boot was detected at +15.977 s, with all lab checks passing at +18.007 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · the test stops its switch, so it is not captured.
- switch-a2:eth1 · 213 frames (104 from 52:54:00:38:a0:01, 109 from 52:54:00:9c:9e:01), most in 10 s: 72, from 35.7018 s (switch-a1 power restored), most in 1 s: 36 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 314 frames (157 from 52:54:00:51:9d:01, 157 from 52:54:00:e1:7d:01), most in 10 s: 52, from 5.19958 s (Baseline), most in 1 s: 10 · pass.
- switch-b2:eth1 · 314 frames (157 from 52:54:00:51:9d:01, 157 from 52:54:00:e1:7d:01), most in 10 s: 52, from 5.19958 s (Baseline), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.482767 to 66.9922 s, switch-a2 -0.438417 to 67.0305 s, switch-b1 -0.411843 to 67.0668 s, switch-b2 -0.373518 to 67.0975 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.095 | test | power-loss-a-primary started in lab two-pair-strict |
| -0.524 | state | lab state before the test, try 1: pass |
| -0.483 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.438 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.412 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.374 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.366 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.824 | quiet window | clean |
| 3.824 | step | Baseline |
| 7.824 | step | switch-a1 power lost |
| 8.124 | power | cutting power to switch-a1 |
| 8.189 | switch-b1 log | interface,info inter-pair link down |
| 8.302 | switch-b1 log | interface,info ether3 link down |
| 8.513 | power | switch-a1 off and all data cables down |
| 8.702 | switch-a2 log | interface,info ether2 link down |
| 8.705 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.513 | step | switch-a1 power restored |
| 28.563 | power | restoring power to switch-a1 |
| 28.759 | switch-b1 log | interface,info inter-pair link up |
| 28.787 | host1-to-host2 | 93 pings lost at one ping every 100 ms, traffic stopped for 9.571 to 9.776 s, request absent at destination |
| 28.806 | host2-to-host1 | 93 pings lost at one ping every 100 ms, traffic stopped for 9.568 to 9.775 s, reply absent at source |
| 29.303 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.320 | power | switch-a1 running and all data cables up |
| 29.696 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.697 | switch-a2 log | bridge,warning "bridge" peer link down |
| 43.988 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe38:a000 via rest-api |
| 46.570 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.570 | step | Power recovery |
| 65.571 | steps | last step ended |
| 66.457 | state | check after the steps: pass |
| 66.457 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.457 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.457 | state | All four switches run with spanning tree off. pass |
| 66.457 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.457 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.457 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.457 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.457 | streams | measurement ended; captures wait for final replies |
| 66.969 | stopped | captures and streams stopped |
| 66.992 | switch-a1 log | script,info networka power-loss-a-primary end |
| 67.031 | switch-a2 log | script,info networka power-loss-a-primary end |
| 67.067 | switch-b1 log | script,info networka power-loss-a-primary end |
| 67.097 | switch-b2 log | script,info networka power-loss-a-primary end |
| 67.102 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
