# PASS — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure both directions between the hosts on the two MLAG pairs.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.050 s.
- The new boot was detected at +24.053 s, with all lab checks passing at +26.085 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 206 frames (110 from 52:54:00:38:a0:01, 96 from 52:54:00:9c:9e:01), most in 10 s: 64, from 45.612 s (switch-a2 power restored), most in 1 s: 28 · pass.
- switch-a2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 352 frames (176 from 52:54:00:51:9d:01, 176 from 52:54:00:e1:7d:01), most in 10 s: 52, from -0.001471 s (before the quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 352 frames (176 from 52:54:00:51:9d:01, 176 from 52:54:00:e1:7d:01), most in 10 s: 52, from -0.001478 s (before the quiet window), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.494174 to 75.0552 s, switch-a2 -0.450449 to 75.0858 s, switch-b1 -0.40648 to 75.1153 s, switch-b2 -0.383061 to 75.1609 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.088 | test | power-loss-a-secondary started in lab two-pair-strict |
| -0.533 | state | lab state before the test, try 1: pass |
| -0.494 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -0.450 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -0.406 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -0.383 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -0.382 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.114 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at switch-a1:eth1 |
| -0.058 | capture | started at switch-b1:eth1 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.833 | quiet window | clean |
| 3.833 | step | Baseline |
| 7.833 | step | switch-a2 power lost |
| 8.127 | power | cutting power to switch-a2 |
| 8.139 | switch-b2 log | interface,info inter-pair link down |
| 8.497 | power | switch-a2 off and all data cables down |
| 8.606 | switch-a1 log | interface,info ether2 link down |
| 8.609 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.894 | switch-b2 log | interface,info ether3 link down |
| 28.497 | step | switch-a2 power restored |
| 28.547 | power | restoring power to switch-a2 |
| 28.708 | switch-b2 log | interface,info inter-pair link up |
| 28.908 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.305 | power | switch-a2 running and all data cables up |
| 29.608 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.616 | switch-a1 log | bridge,warning "bridge" peer link down |
| 40.615 | switch-a1 log | bridge,warning "bridge" peer link down |
| 52.147 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe9c:9e00 via rest-api |
| 54.632 | recovery | full lab state after the power loss of switch-a2: pass |
| 70.632 | step | Power recovery |
| 73.633 | steps | last step ended |
| 74.509 | state | check after the steps: pass |
| 74.509 | state | All four switches run RouterOS 7.26rc4. pass |
| 74.509 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.509 | state | All four switches run with spanning tree off. pass |
| 74.509 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.509 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 74.509 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.509 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.509 | streams | measurement ended; captures wait for final replies |
| 75.021 | stopped | captures and streams stopped |
| 75.055 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 75.086 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 75.115 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 75.161 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 75.162 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
