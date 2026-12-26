# PASS — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.042 s.
- The new boot was detected at +24.091 s, with all lab checks passing at +26.103 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 354 frames (177 from 52:54:00:10:6b:01, 177 from 52:54:00:2e:b7:01), most in 10 s: 56, from 0.22583 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 354 frames (177 from 52:54:00:10:6b:01, 177 from 52:54:00:2e:b7:01), most in 10 s: 56, from 0.225839 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 213 frames (113 from 52:54:00:4c:21:01, 100 from 52:54:00:bc:63:01), most in 10 s: 71, from 44.486 s (switch-b2 power restored), most in 1 s: 28 · pass.
- switch-b2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.47531 to 75.0231 s, switch-a2 -0.432366 to 75.0578 s, switch-b1 -0.393386 to 75.0959 s, switch-b2 -0.369381 to 75.1407 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.036 | test | power-loss-b-secondary started in lab two-pair-strict-min-links-1 |
| -0.508 | state | lab state before the test, try 1: pass |
| -0.475 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.432 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.393 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.369 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.368 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.113 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.113 | state | All four switches run with spanning tree off. pass |
| -0.113 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.113 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.113 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-a2:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.810 | quiet window | clean |
| 3.811 | step | Baseline |
| 7.811 | step | switch-b2 power lost |
| 8.086 | power | cutting power to switch-b2 |
| 8.097 | switch-a2 log | interface,info inter-pair link down |
| 8.259 | switch-a2 log | interface,info ether3 link down |
| 8.450 | power | switch-b2 off and all data cables down |
| 8.784 | switch-b1 log | interface,info ether2 link down |
| 8.785 | switch-b1 log | bridge,warning "bridge" peer link down |
| 28.451 | step | switch-b2 power restored |
| 28.492 | power | restoring power to switch-b2 |
| 28.795 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.258 | power | switch-b2 running and all data cables up |
| 29.274 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 33.794 | switch-b1 log | bridge,warning "bridge" peer link down |
| 39.803 | switch-b1 log | bridge,warning "bridge" peer link down |
| 47.037 | switch-a2 log | interface,info inter-pair link up |
| 52.212 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:febc:6300 via rest-api |
| 54.595 | recovery | full lab state after the power loss of switch-b2: pass |
| 70.596 | step | Power recovery |
| 73.596 | steps | last step ended |
| 74.470 | state | check after the steps: pass |
| 74.470 | state | All four switches run RouterOS 7.26rc4. pass |
| 74.470 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.470 | state | All four switches run with spanning tree off. pass |
| 74.470 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.470 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 74.470 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.470 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.471 | streams | measurement ended; captures wait for final replies |
| 74.983 | stopped | captures and streams stopped |
| 75.023 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 75.058 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 75.096 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 75.141 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 75.144 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
