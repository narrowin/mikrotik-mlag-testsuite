# PASS — power-loss-b-secondary

Withdraw all data cables of switch-b2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power lost | host1:via-secondaries → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209062 s | pass |
| switch-b2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b2 power restored | host1:via-secondaries → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b2** · pass

- Data cables lost carrier and the guest was paused for 20.058 s.
- The new boot was detected at +24.162 s, with all lab checks passing at +26.238 s after power-on dispatch, against a 180 s recovery deadline.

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
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 344 frames (172 from 52:54:00:70:25:01, 172 from 52:54:00:b7:af:01), most in 10 s: 54, from 24.6141 s (switch-b2 power lost), most in 1 s: 12 · pass.
- switch-a2:eth1 · 344 frames (172 from 52:54:00:70:25:01, 172 from 52:54:00:b7:af:01), most in 10 s: 54, from 24.6141 s (switch-b2 power lost), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 207 frames (111 from 52:54:00:5b:77:01, 96 from 52:54:00:6b:3b:01), most in 10 s: 77, from 46.9724 s (switch-b2 power restored), most in 1 s: 34 · pass.
- switch-b2:eth1 · the test stops its switch, so it is not captured.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.474332 to 75.4211 s, switch-a2 -0.447761 to 75.4592 s, switch-b1 -0.425649 to 75.4906 s, switch-b2 -0.39426 to 75.5333 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.087 | test | power-loss-b-secondary started in lab two-pair-strict-min-links-1 |
| -0.494 | state | lab state before the test, try 1: pass |
| -0.474 | switch-a1 log | script,info networka power-loss-b-secondary start |
| -0.448 | switch-a2 log | script,info networka power-loss-b-secondary start |
| -0.426 | switch-b1 log | script,info networka power-loss-b-secondary start |
| -0.394 | switch-b2 log | script,info networka power-loss-b-secondary start |
| -0.391 | switch log | marker 'networka power-loss-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.131 | state | check before the steps: pass |
| -0.131 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.131 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.131 | state | All four switches run with spanning tree off. pass |
| -0.131 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.131 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.131 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.131 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:eth2 |
| -0.114 | capture | started at host1:via-secondaries |
| -0.114 | capture | started at host2:eth2 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at host2:eth1 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a1:eth2 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-a2:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.993 | quiet window | clean |
| 3.993 | step | Baseline |
| 7.993 | step | switch-b2 power lost |
| 8.300 | power | cutting power to switch-b2 |
| 8.315 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 1 of 1 |
| 8.396 | switch-a2 log | interface,info inter-pair link down |
| 8.698 | power | switch-b2 off and all data cables down |
| 8.834 | switch-a2 log | interface,info ether3 link down |
| 8.950 | switch-b1 log | interface,info ether2 link down |
| 8.953 | switch-b1 log | bridge,warning "bridge" peer link down |
| 28.698 | step | switch-b2 power restored |
| 28.756 | power | restoring power to switch-b2 |
| 28.974 | switch-b1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.567 | power | switch-b2 running and all data cables up |
| 29.854 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 33.971 | switch-b1 log | bridge,warning "bridge" peer link down |
| 39.970 | switch-b1 log | bridge,warning "bridge" peer link down |
| 45.969 | switch-b1 log | bridge,warning "bridge" peer link down |
| 49.315 | switch-a2 log | interface,info inter-pair link up |
| 52.536 | switch-b2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe6b:3b00 via rest-api |
| 54.994 | recovery | full lab state after the power loss of switch-b2: pass |
| 70.995 | step | Power recovery |
| 73.995 | steps | last step ended |
| 74.884 | state | check after the steps: pass |
| 74.884 | state | All four switches run RouterOS 7.26rc4. pass |
| 74.884 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 74.884 | state | All four switches run with spanning tree off. pass |
| 74.884 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 74.884 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 74.884 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 74.884 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.884 | streams | measurement ended; captures wait for final replies |
| 75.396 | stopped | captures and streams stopped |
| 75.421 | switch-a1 log | script,info networka power-loss-b-secondary end |
| 75.459 | switch-a2 log | script,info networka power-loss-b-secondary end |
| 75.491 | switch-b1 log | script,info networka power-loss-b-secondary end |
| 75.533 | switch-b2 log | script,info networka power-loss-b-secondary end |
| 75.535 | switch log | marker 'networka power-loss-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
