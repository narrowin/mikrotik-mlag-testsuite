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

- Data cables lost carrier and the guest was paused for 20.051 s.
- The new boot was detected at +9.893 s, with all lab checks passing at +11.599 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 183 frames (94 from 52:54:00:28:ee:01, 89 from 52:54:00:5e:fa:01), most in 10 s: 71, from 36.0297 s (switch-a2 power restored), most in 1 s: 34 · pass.
- switch-a2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 290 frames (145 from 52:54:00:0b:75:01, 145 from 52:54:00:31:19:01), most in 10 s: 56, from 6.05761 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 290 frames (145 from 52:54:00:0b:75:01, 145 from 52:54:00:31:19:01), most in 10 s: 56, from 6.05762 s (Baseline), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.502006 to 60.6438 s, switch-a2 -0.46506 to 60.6824 s, switch-b1 -0.422169 to 60.7162 s, switch-b2 -0.371932 to 60.7505 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.107 | test | power-loss-a-secondary started in lab two-pair |
| -0.541 | state | lab state before the test, try 1: pass |
| -0.502 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -0.465 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -0.422 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -0.372 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -0.370 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.114 | state | check before the steps: pass |
| -0.114 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.114 | state | All four switches run with spanning tree off. pass |
| -0.114 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.114 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.114 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.849 | quiet window | clean |
| 3.849 | step | Baseline |
| 7.849 | step | switch-a2 power lost |
| 8.163 | power | cutting power to switch-a2 |
| 8.208 | switch-a1 log | interface,info ether2 link down |
| 8.211 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.260 | switch-b2 log | interface,info inter-pair link down |
| 8.577 | power | switch-a2 off and all data cables down |
| 9.000 | switch-b2 log | interface,info ether3 link down |
| 28.577 | step | switch-a2 power restored |
| 28.628 | power | restoring power to switch-a2 |
| 28.940 | switch-b2 log | interface,info inter-pair link up |
| 29.042 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.225 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.483 | power | switch-a2 running and all data cables up |
| 34.224 | switch-a1 log | bridge,warning "bridge" peer link down |
| 39.146 | switch-a2 log | system,error,critical router was rebooted without proper shutdown |
| 39.146 | switch-a2 log | interface,info lo link up |
| 39.146 | switch-a2 log | interface,info mgmt link up |
| 39.146 | switch-a2 log | interface,info inter-pair link up |
| 39.146 | switch-a2 log | interface,info host2 link up |
| 39.146 | switch-a2 log | interface,info inter-pair link down |
| 39.146 | switch-a2 log | interface,info inter-pair link up |
| 39.146 | switch-a2 log | interface,info host2 link down |
| 39.146 | switch-a2 log | interface,info host2 link up |
| 39.146 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe5e:fa00 via rest-api |
| 40.227 | recovery | full lab state after the power loss of switch-a2: pass |
| 56.227 | step | Power recovery |
| 59.227 | steps | last step ended |
| 60.112 | state | check after the steps: pass |
| 60.112 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.112 | state | All four switches run with spanning tree off. pass |
| 60.112 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 60.112 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.112 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.112 | streams | measurement ended; captures wait for final replies |
| 60.621 | stopped | captures and streams stopped |
| 60.644 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 60.682 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 60.716 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 60.750 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 60.760 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
