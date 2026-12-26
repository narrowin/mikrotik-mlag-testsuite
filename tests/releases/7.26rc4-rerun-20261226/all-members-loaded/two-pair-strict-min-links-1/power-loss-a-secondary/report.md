# PASS — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:via-secondaries → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208011 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host1:via-secondaries → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.207653 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.055 s.
- The new boot was detected at +16.043 s, with all lab checks passing at +18.115 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 204 frames (105 from 52:54:00:70:25:01, 99 from 52:54:00:b7:af:01), most in 10 s: 77, from 37.7899 s (switch-a2 power restored), most in 1 s: 34 · pass.
- switch-a2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 316 frames (158 from 52:54:00:5b:77:01, 158 from 52:54:00:6b:3b:01), most in 10 s: 56, from 0.662158 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 316 frames (158 from 52:54:00:5b:77:01, 158 from 52:54:00:6b:3b:01), most in 10 s: 56, from 0.66215 s (quiet window), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.492854 to 67.3688 s, switch-a2 -0.456248 to 67.4028 s, switch-b1 -0.427012 to 67.4414 s, switch-b2 -0.39312 to 67.4813 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.099 | test | power-loss-a-secondary started in lab two-pair-strict-min-links-1 |
| -0.530 | state | lab state before the test, try 1: pass |
| -0.493 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -0.456 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -0.427 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -0.393 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -0.389 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.130 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.130 | state | All four switches run with spanning tree off. pass |
| -0.130 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.130 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.130 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.113 | capture | started at host1:via-secondaries |
| -0.113 | capture | started at host2:bond0 |
| -0.113 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.075 | quiet window | clean |
| 4.075 | step | Baseline |
| 8.075 | step | switch-a2 power lost |
| 8.380 | power | cutting power to switch-a2 |
| 8.416 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 0 of 1 |
| 8.457 | switch-b2 log | interface,info inter-pair link down |
| 8.767 | power | switch-a2 off and all data cables down |
| 8.855 | switch-a1 log | interface,info ether2 link down |
| 8.857 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.956 | switch-b2 log | interface,info ether3 link down |
| 28.768 | step | switch-a2 power restored |
| 28.822 | power | restoring power to switch-a2 |
| 29.637 | power | switch-a2 running and all data cables up |
| 29.883 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.966 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.892 | switch-a1 log | bridge,warning "bridge" peer link down |
| 39.587 | switch-b2 log | interface,info inter-pair link up |
| 39.612 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1 |
| 40.905 | switch-a2 log | system,error,critical router was rebooted without proper shutdown |
| 40.905 | switch-a2 log | interface,info lo link up |
| 40.905 | switch-a2 log | interface,info mgmt link up |
| 40.905 | switch-a2 log | interface,info host2 link up |
| 40.905 | switch-a2 log | interface,info host2 link down |
| 40.905 | switch-a2 log | interface,info host2 link up |
| 40.905 | switch-a2 log | interface,info inter-pair link up |
| 40.905 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:feb7:af00 via rest-api |
| 46.937 | recovery | full lab state after the power loss of switch-a2: pass |
| 62.938 | step | Power recovery |
| 65.938 | steps | last step ended |
| 66.813 | state | check after the steps: pass |
| 66.813 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.813 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.813 | state | All four switches run with spanning tree off. pass |
| 66.813 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.813 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 66.813 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.813 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.813 | streams | measurement ended; captures wait for final replies |
| 67.329 | stopped | captures and streams stopped |
| 67.369 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 67.403 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 67.441 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 67.481 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 67.491 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
