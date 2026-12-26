# PASS — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209017 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207022 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207969 s | pass |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.039 s.
- The new boot was detected at +9.822 s, with all lab checks passing at +11.871 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 290 frames (145 from 52:54:00:10:6b:01, 145 from 52:54:00:2e:b7:01), most in 10 s: 56, from 0.991167 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 290 frames (145 from 52:54:00:10:6b:01, 145 from 52:54:00:2e:b7:01), most in 10 s: 56, from 0.991175 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · the test stops its switch, so it is not captured.
- switch-b2:eth1 · 187 frames (91 from 52:54:00:4c:21:01, 96 from 52:54:00:bc:63:01), most in 10 s: 66, from 35.1762 s (switch-b1 power restored), most in 1 s: 28 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.50088 to 60.8452 s, switch-a2 -0.456602 to 60.8874 s, switch-b1 -0.421581 to 60.9185 s, switch-b2 -0.384289 to 60.9482 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.134 | test | power-loss-b-primary started in lab two-pair-strict-min-links-1 |
| -0.542 | state | lab state before the test, try 1: pass |
| -0.501 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.457 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.422 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.384 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.380 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.837 | quiet window | clean |
| 3.837 | step | Baseline |
| 7.837 | step | switch-b1 power lost |
| 8.128 | power | cutting power to switch-b1 |
| 8.164 | switch-b2 log | interface,info ether2 link down |
| 8.166 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.218 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source |
| 8.218 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 8.243 | switch-a1 log | interface,info inter-pair link down |
| 8.318 | switch-a1 log | interface,info ether3 link down |
| 8.498 | power | switch-b1 off and all data cables down |
| 28.498 | step | switch-b1 power restored |
| 28.536 | power | restoring power to switch-b1 |
| 29.175 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.293 | power | switch-b1 running and all data cables up |
| 29.319 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.173 | switch-b2 log | bridge,warning "bridge" peer link down |
| 38.162 | switch-a1 log | interface,info inter-pair link up |
| 38.169 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 38.920 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe4c:2100 via rest-api |
| 38.920 | switch-b1 log | interface,info inter-pair link up |
| 40.407 | recovery | full lab state after the power loss of switch-b1: pass |
| 56.408 | step | Power recovery |
| 59.408 | steps | last step ended |
| 60.293 | state | check after the steps: pass |
| 60.293 | state | All four switches run RouterOS 7.26rc4. pass |
| 60.293 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.293 | state | All four switches run with spanning tree off. pass |
| 60.293 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 60.293 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 60.293 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.293 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.294 | streams | measurement ended; captures wait for final replies |
| 60.805 | stopped | captures and streams stopped |
| 60.845 | switch-a1 log | script,info networka power-loss-b-primary end |
| 60.887 | switch-a2 log | script,info networka power-loss-b-primary end |
| 60.919 | switch-b1 log | script,info networka power-loss-b-primary end |
| 60.948 | switch-b2 log | script,info networka power-loss-b-primary end |
| 60.951 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
