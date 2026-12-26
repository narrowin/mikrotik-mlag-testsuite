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

- Data cables lost carrier and the guest was paused for 20.048 s.
- The new boot was detected at +15.979 s, with all lab checks passing at +17.986 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 314 frames (157 from 52:54:00:38:a0:01, 157 from 52:54:00:9c:9e:01), most in 10 s: 59, from 0.40429 s (quiet window), most in 1 s: 12 · pass.
- switch-a2:eth1 · 314 frames (157 from 52:54:00:38:a0:01, 157 from 52:54:00:9c:9e:01), most in 10 s: 59, from 0.40432 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 214 frames (104 from 52:54:00:51:9d:01, 110 from 52:54:00:e1:7d:01), most in 10 s: 79, from 36.5551 s (switch-b2 power restored), most in 1 s: 36 · pass.
- switch-b2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.464871 to 66.9614 s, switch-a2 -0.434864 to 67.0007 s, switch-b1 -0.401236 to 67.0432 s, switch-b2 -0.372149 to 67.0738 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.035 | test | power-loss-b-secondary started in lab two-pair-strict |
| -0.488 | state | lab state before the test, try 1: pass |
| -0.465 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.435 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.401 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.372 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.371 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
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
| -0.058 | capture | started at switch-b1:eth1 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.831 | quiet window | clean |
| 3.831 | step | Baseline |
| 7.831 | step | switch-b2 power lost |
| 8.123 | power | cutting power to switch-b2 |
| 8.207 | switch-a2 log | interface,info inter-pair link down |
| 8.453 | switch-a2 log | interface,info ether3 link down |
| 8.505 | power | switch-b2 off and all data cables down |
| 8.869 | switch-b1 log | interface,info ether2 link down |
| 8.871 | switch-b1 log | bridge,warning "bridge" peer link down |
| 28.505 | step | switch-b2 power restored |
| 28.552 | power | restoring power to switch-b2 |
| 28.776 | switch-a2 log | interface,info inter-pair link up |
| 28.879 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.311 | power | switch-b2 running and all data cables up |
| 29.478 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 33.880 | switch-b1 log | bridge,warning "bridge" peer link down |
| 43.993 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe51:9d00 via rest-api |
| 46.538 | recovery | full lab state after the power loss of switch-b2: pass |
| 62.538 | step | Power recovery |
| 65.539 | steps | last step ended |
| 66.419 | state | check after the steps: pass |
| 66.419 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.419 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.419 | state | All four switches run with spanning tree off. pass |
| 66.419 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.419 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.419 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.419 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.419 | streams | measurement ended; captures wait for final replies |
| 66.932 | stopped | captures and streams stopped |
| 66.961 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 67.001 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 67.043 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 67.074 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 67.075 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
