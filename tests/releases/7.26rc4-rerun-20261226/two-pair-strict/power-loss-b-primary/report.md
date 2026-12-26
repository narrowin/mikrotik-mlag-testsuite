# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20787 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208006 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 92 at one ping every 100 ms | 9.46588 to 9.6709 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 92 at one ping every 100 ms | 9.46401 to 9.67304 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.048 s.
- The new boot was detected at +10.806 s, with all lab checks passing at +12.835 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 282 frames (141 from 52:54:00:38:a0:01, 141 from 52:54:00:9c:9e:01), most in 10 s: 52, from 0.345904 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 282 frames (141 from 52:54:00:38:a0:01, 141 from 52:54:00:9c:9e:01), most in 10 s: 52, from 0.345912 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · the test stops its switch, so it is not captured.
- switch-b2:eth1 · 178 frames (92 from 52:54:00:51:9d:01, 86 from 52:54:00:e1:7d:01), most in 10 s: 74, from 36.6537 s (switch-b1 power restored), most in 1 s: 31 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.485802 to 61.7969 s, switch-a2 -0.451645 to 61.8282 s, switch-b1 -0.415538 to 61.8657 s, switch-b2 -0.376593 to 61.9148 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.094 | test | power-loss-b-primary started in lab two-pair-strict |
| -0.518 | state | lab state before the test, try 1: pass |
| -0.486 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.452 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.416 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.377 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.372 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.832 | quiet window | clean |
| 3.833 | step | Baseline |
| 7.833 | step | switch-b1 power lost |
| 8.127 | power | cutting power to switch-b1 |
| 8.211 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 8.220 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.239 | switch-a1 log | interface,info inter-pair link down |
| 8.371 | switch-a1 log | interface,info ether3 link down |
| 8.499 | power | switch-b1 off and all data cables down |
| 8.679 | switch-b2 log | interface,info ether2 link down |
| 8.682 | switch-b2 log | bridge,warning "bridge" peer link down |
| 28.499 | step | switch-b1 power restored |
| 28.547 | power | restoring power to switch-b1 |
| 28.806 | switch-a1 log | interface,info inter-pair link up |
| 28.881 | host1-to-host2 | 92 pings lost at one ping every 100 ms, traffic stopped for 9.466 to 9.671 s, reply absent at source |
| 28.907 | host2-to-host1 | 92 pings lost at one ping every 100 ms, traffic stopped for 9.464 to 9.673 s, request absent at destination |
| 29.316 | power | switch-b1 running and all data cables up |
| 29.375 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.723 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.722 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.770 | switch-b1 log | system,error,critical router was rebooted without proper shutdown |
| 39.770 | switch-b1 log | interface,info lo link up |
| 39.770 | switch-b1 log | interface,info mgmt link up |
| 39.770 | switch-b1 log | interface,info inter-pair link up |
| 39.770 | switch-b1 log | interface,info host1 link up |
| 39.770 | switch-b1 log | interface,info inter-pair link down |
| 39.770 | switch-b1 log | interface,info inter-pair link up |
| 39.770 | switch-b1 log | interface,info host1 link down |
| 39.770 | switch-b1 log | interface,info host1 link up |
| 39.770 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fee1:7d00 via rest-api |
| 41.382 | recovery | full lab state after the power loss of switch-b1: pass |
| 57.382 | step | Power recovery |
| 60.383 | steps | last step ended |
| 61.260 | state | check after the steps: pass |
| 61.260 | state | All four switches run RouterOS 7.26rc4. pass |
| 61.260 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 61.260 | state | All four switches run with spanning tree off. pass |
| 61.260 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 61.260 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 61.260 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 61.260 | state | Both cables of every host are eligible in its LACP bond. pass |
| 61.260 | streams | measurement ended; captures wait for final replies |
| 61.771 | stopped | captures and streams stopped |
| 61.797 | switch-a1 log | script,info networka power-loss-b-primary end |
| 61.828 | switch-a2 log | script,info networka power-loss-b-primary end |
| 61.866 | switch-b1 log | script,info networka power-loss-b-primary end |
| 61.915 | switch-b2 log | script,info networka power-loss-b-primary end |
| 61.917 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
