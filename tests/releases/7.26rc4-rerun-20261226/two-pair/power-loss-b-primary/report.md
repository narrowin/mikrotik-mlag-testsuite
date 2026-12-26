# FAIL — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

- Step switch-b1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.20681 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207878 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 95 at one ping every 100 ms | 9.775 to 9.98301 s | fail |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 95 at one ping every 100 ms | 9.77603 to 9.98263 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.052 s.
- The new boot was detected at +9.815 s, with all lab checks passing at +17.720 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 310 frames (155 from 52:54:00:28:ee:01, 155 from 52:54:00:5e:fa:01), most in 10 s: 52, from 20.0247 s (switch-b1 power lost), most in 1 s: 10 · pass.
- switch-a2:eth1 · 310 frames (155 from 52:54:00:28:ee:01, 155 from 52:54:00:5e:fa:01), most in 10 s: 52, from 20.0247 s (switch-b1 power lost), most in 1 s: 10 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · the test stops its switch, so it is not captured.
- switch-b2:eth1 · 216 frames (105 from 52:54:00:0b:75:01, 111 from 52:54:00:31:19:01), most in 10 s: 71, from 36.3793 s (switch-b1 power restored), most in 1 s: 28 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.465846 to 66.8999 s, switch-a2 -0.421666 to 66.9411 s, switch-b1 -0.392897 to 66.9707 s, switch-b2 -0.3686 to 66.9954 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -41.295 | test | power-loss-b-primary started in lab two-pair |
| -5.846 | state | lab state before the test, try 1: fail |
| -0.500 | state | lab state before the test, try 2: pass |
| -0.466 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.422 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.393 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.369 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.364 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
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
| 3.827 | quiet window | clean |
| 3.827 | step | Baseline |
| 7.827 | step | switch-b1 power lost |
| 8.123 | power | cutting power to switch-b1 |
| 8.211 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 8.215 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 8.232 | switch-a1 log | interface,info inter-pair link down |
| 8.285 | switch-a1 log | interface,info ether3 link down |
| 8.708 | power | switch-b1 off and all data cables down |
| 9.089 | switch-b2 log | interface,info ether2 link down |
| 9.091 | switch-b2 log | bridge,warning "bridge" peer link down |
| 28.709 | step | switch-b1 power restored |
| 28.761 | power | restoring power to switch-b1 |
| 29.022 | switch-a1 log | interface,info inter-pair link up |
| 29.093 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.103 | host2-to-host1 | 95 pings lost at one ping every 100 ms, traffic stopped for 9.776 to 9.983 s, request absent at destination |
| 29.112 | host1-to-host2 | 95 pings lost at one ping every 100 ms, traffic stopped for 9.775 to 9.983 s, reply absent at source |
| 29.286 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.565 | power | switch-b1 running and all data cables up |
| 34.098 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.117 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe0b:7500 via rest-api |
| 40.263 | recovery | full lab state after the power loss of switch-b1: fail |
| 46.481 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.481 | step | Power recovery |
| 65.482 | steps | last step ended |
| 66.358 | state | check after the steps: pass |
| 66.358 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.358 | state | All four switches run with spanning tree off. pass |
| 66.358 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 66.358 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.358 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.358 | streams | measurement ended; captures wait for final replies |
| 66.866 | stopped | captures and streams stopped |
| 66.900 | switch-a1 log | script,info networka power-loss-b-primary end |
| 66.941 | switch-a2 log | script,info networka power-loss-b-primary end |
| 66.971 | switch-b1 log | script,info networka power-loss-b-primary end |
| 66.995 | switch-b2 log | script,info networka power-loss-b-primary end |
| 66.998 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
