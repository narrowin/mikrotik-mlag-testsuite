# PASS — power-loss-b-primary

Withdraw all data cables of switch-b1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208002 s | pass |
| switch-b1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208065 s | pass |
| switch-b1 power lost | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-b1 power restored | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-b1** · pass

- Data cables lost carrier and the guest was paused for 20.067 s.
- The new boot was detected at +16.058 s, with all lab checks passing at +18.103 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch-a1:eth1 · 314 frames (157 from 52:54:00:70:25:01, 157 from 52:54:00:b7:af:01), most in 10 s: 54, from 2.70566 s (quiet window), most in 1 s: 16 · pass.
- switch-a2:eth1 · 314 frames (157 from 52:54:00:70:25:01, 157 from 52:54:00:b7:af:01), most in 10 s: 54, from 2.70567 s (quiet window), most in 1 s: 16 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · the test stops its switch, so it is not captured.
- switch-b2:eth1 · 209 frames (101 from 52:54:00:5b:77:01, 108 from 52:54:00:6b:3b:01), most in 10 s: 74, from 37.9153 s (switch-b1 power restored), most in 1 s: 36 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.510541 to 67.3076 s, switch-a2 -0.475675 to 67.3479 s, switch-b1 -0.440018 to 67.3909 s, switch-b2 -0.393899 to 67.415 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.140 | test | power-loss-b-primary started in lab two-pair-strict-min-links-1 |
| -0.540 | state | lab state before the test, try 1: pass |
| -0.511 | switch-a1 log | script,info networka power-loss-b-primary start |
| -0.476 | switch-a2 log | script,info networka power-loss-b-primary start |
| -0.440 | switch-b1 log | script,info networka power-loss-b-primary start |
| -0.394 | switch-b2 log | script,info networka power-loss-b-primary start |
| -0.389 | switch log | marker 'networka power-loss-b-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.129 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.129 | state | All four switches run with spanning tree off. pass |
| -0.129 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.129 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.129 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.113 | capture | started at host1:bond0 |
| -0.113 | capture | started at host1:eth1 |
| -0.113 | capture | started at host1:eth2 |
| -0.112 | capture | started at host1:via-secondaries |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a1:eth2 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-a2:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.980 | quiet window | clean |
| 3.980 | step | Baseline |
| 7.980 | step | switch-b1 power lost |
| 8.289 | power | cutting power to switch-b1 |
| 8.313 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1 |
| 8.316 | switch-a1 log | interface,info inter-pair link down |
| 8.320 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 0 of 1 |
| 8.716 | power | switch-b1 off and all data cables down |
| 8.828 | switch-a1 log | interface,info ether3 link down |
| 8.901 | switch-b2 log | interface,info ether2 link down |
| 8.904 | switch-b2 log | bridge,warning "bridge" peer link down |
| 28.717 | step | switch-b1 power restored |
| 28.783 | power | restoring power to switch-b1 |
| 29.614 | power | switch-b1 running and all data cables up |
| 29.847 | switch-a1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.897 | switch-b2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.906 | switch-b2 log | bridge,warning "bridge" peer link down |
| 39.665 | switch-a1 log | interface,info inter-pair link up |
| 40.495 | switch-b1 log | interface,info inter-pair link up |
| 40.495 | switch-b1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe5b:7700 via rest-api |
| 46.886 | recovery | full lab state after the power loss of switch-b1: pass |
| 62.887 | step | Power recovery |
| 65.887 | steps | last step ended |
| 66.765 | state | check after the steps: pass |
| 66.765 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.765 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.765 | state | All four switches run with spanning tree off. pass |
| 66.765 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.765 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 66.765 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.765 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.765 | streams | measurement ended; captures wait for final replies |
| 67.283 | stopped | captures and streams stopped |
| 67.308 | switch-a1 log | script,info networka power-loss-b-primary end |
| 67.348 | switch-a2 log | script,info networka power-loss-b-primary end |
| 67.391 | switch-b1 log | script,info networka power-loss-b-primary end |
| 67.415 | switch-b2 log | script,info networka power-loss-b-primary end |
| 67.417 | switch log | marker 'networka power-loss-b-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
