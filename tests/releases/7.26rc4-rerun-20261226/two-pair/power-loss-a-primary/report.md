# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.206993 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208004 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 85 at one ping every 100 ms | 8.73602 to 8.94303 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 85 at one ping every 100 ms | 8.73603 to 8.94401 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.055 s.
- The new boot was detected at +9.807 s, with all lab checks passing at +11.504 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · the test stops its switch, so it is not captured.
- switch-a2:eth1 · 185 frames (90 from 52:54:00:28:ee:01, 95 from 52:54:00:5e:fa:01), most in 10 s: 77, from 36.0539 s (switch-a1 power restored), most in 1 s: 34 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 282 frames (141 from 52:54:00:0b:75:01, 141 from 52:54:00:31:19:01), most in 10 s: 52, from 40.9591 s (switch-a1 power restored), most in 1 s: 8 · pass.
- switch-b2:eth1 · 282 frames (141 from 52:54:00:0b:75:01, 141 from 52:54:00:31:19:01), most in 10 s: 52, from 40.9591 s (switch-a1 power restored), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.487402 to 60.5467 s, switch-a2 -0.447161 to 60.591 s, switch-b1 -0.405458 to 60.6312 s, switch-b2 -0.366527 to 60.6777 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.070 | test | power-loss-a-primary started in lab two-pair |
| -0.518 | state | lab state before the test, try 1: pass |
| -0.487 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.447 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.405 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.367 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.356 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.849 | quiet window | clean |
| 3.850 | step | Baseline |
| 7.850 | step | switch-a1 power lost |
| 8.141 | power | cutting power to switch-a1 |
| 8.163 | switch-b1 log | interface,info inter-pair link down |
| 8.213 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.213 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 8.386 | switch-a2 log | interface,info ether2 link down |
| 8.390 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.554 | power | switch-a1 off and all data cables down |
| 9.028 | switch-b1 log | interface,info ether3 link down |
| 28.555 | step | switch-a1 power restored |
| 28.609 | power | restoring power to switch-a1 |
| 28.843 | switch-b1 log | interface,info inter-pair link up |
| 28.911 | host2-to-host1 | 85 pings lost at one ping every 100 ms, traffic stopped for 8.736 to 8.944 s, reply absent at source |
| 28.911 | host1-to-host2 | 85 pings lost at one ping every 100 ms, traffic stopped for 8.736 to 8.943 s, request absent at destination |
| 29.033 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.385 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.425 | power | switch-a1 running and all data cables up |
| 34.383 | switch-a2 log | bridge,warning "bridge" peer link down |
| 39.012 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe28:ee00 via rest-api |
| 40.113 | recovery | full lab state after the power loss of switch-a1: pass |
| 56.114 | step | Power recovery |
| 59.114 | steps | last step ended |
| 59.990 | state | check after the steps: pass |
| 59.990 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 59.990 | state | All four switches run with spanning tree off. pass |
| 59.990 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 59.990 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 59.990 | state | Both cables of every host are eligible in its LACP bond. pass |
| 59.991 | streams | measurement ended; captures wait for final replies |
| 60.505 | stopped | captures and streams stopped |
| 60.547 | switch-a1 log | script,info networka power-loss-a-primary end |
| 60.591 | switch-a2 log | script,info networka power-loss-a-primary end |
| 60.631 | switch-b1 log | script,info networka power-loss-a-primary end |
| 60.678 | switch-b2 log | script,info networka power-loss-a-primary end |
| 60.682 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
