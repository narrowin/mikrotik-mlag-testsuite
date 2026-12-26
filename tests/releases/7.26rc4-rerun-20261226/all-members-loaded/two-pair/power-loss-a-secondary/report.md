# FAIL — power-loss-a-secondary

Withdraw all data cables of switch-a2 in its checked MLAG secondary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step switch-a2 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power lost | host1:via-secondaries → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209107 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host1:via-secondaries → host2:bond0 | 5 s | 82 at one ping every 100 ms | 8.42763 to 8.63201 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.037 s.
- The new boot was detected at +9.769 s, with all lab checks passing at +11.489 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch-a1:eth1 · 187 frames (96 from 52:54:00:5e:2c:01, 91 from 52:54:00:d0:78:01), most in 10 s: 72, from 35.0047 s (switch-a2 power restored), most in 1 s: 36 · pass.
- switch-a2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 288 frames (144 from 52:54:00:07:75:01, 144 from 52:54:00:38:e3:01), most in 10 s: 56, from -0.046995 s (before the quiet window), most in 1 s: 16 · pass.
- switch-b2:eth1 · 288 frames (144 from 52:54:00:07:75:01, 144 from 52:54:00:38:e3:01), most in 10 s: 56, from -0.047002 s (before the quiet window), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.491089 to 60.4711 s, switch-a2 -0.449786 to 60.5007 s, switch-b1 -0.425478 to 60.5438 s, switch-b2 -0.388516 to 60.5867 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.068 | test | power-loss-a-secondary started in lab two-pair |
| -0.522 | state | lab state before the test, try 1: pass |
| -0.491 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -0.450 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -0.425 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -0.389 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -0.381 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.121 | state | All four switches run with spanning tree off. pass |
| -0.121 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.121 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.121 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.110 | capture | started at host1:eth1 |
| -0.110 | capture | started at host1:eth2 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.060 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.059 | capture | started at switch-b2:eth2 |
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.897 | quiet window | clean |
| 3.897 | step | Baseline |
| 7.897 | step | switch-a2 power lost |
| 8.176 | power | cutting power to switch-a2 |
| 8.214 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 0 of 1 |
| 8.291 | switch-b2 log | interface,info inter-pair link down |
| 8.526 | power | switch-a2 off and all data cables down |
| 9.000 | switch-a1 log | interface,info ether2 link down |
| 9.001 | switch-a1 log | bridge,warning "bridge" peer link down |
| 9.091 | switch-b2 log | interface,info ether3 link down |
| 28.526 | step | switch-a2 power restored |
| 28.563 | power | restoring power to switch-a2 |
| 28.750 | switch-b2 log | interface,info inter-pair link up |
| 28.802 | host1-via-secondaries-to-host2 | 82 pings lost at one ping every 100 ms, traffic stopped for 8.428 to 8.632 s, request absent at destination; lost requests seen at host1:eth1 0 of 82, host1:eth2 82 of 82, host2:eth1 0 of 82, host2:eth2 22 of 82, switch-b1:eth2 0 of 82, switch-b2:eth2 81 of 82 |
| 29.003 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 29.112 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.314 | power | switch-a2 running and all data cables up |
| 34.010 | switch-a1 log | bridge,warning "bridge" peer link down |
| 38.946 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fed0:7800 via rest-api |
| 40.052 | recovery | full lab state after the power loss of switch-a2: pass |
| 56.052 | step | Power recovery |
| 59.053 | steps | last step ended |
| 59.935 | state | check after the steps: pass |
| 59.935 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 59.935 | state | All four switches run with spanning tree off. pass |
| 59.935 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 59.935 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 59.935 | state | Both cables of every host are eligible in its LACP bond. pass |
| 59.935 | streams | measurement ended; captures wait for final replies |
| 60.450 | stopped | captures and streams stopped |
| 60.471 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 60.501 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 60.544 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 60.587 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 60.591 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
