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
| switch-a2 power lost | host1:via-secondaries → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.210704 s | pass |
| switch-a2 power restored | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a2 power restored | host1:via-secondaries → host2:bond0 | 5 s | 115 at one ping every 100 ms | 11.856 to 12.0641 s | fail |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a2** · pass

- Data cables lost carrier and the guest was paused for 20.042 s.
- The new boot was detected at +15.933 s, with all lab checks passing at +17.950 s after power-on dispatch, against a 180 s recovery deadline.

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
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 199 frames (103 from 52:54:00:8c:54:01, 96 from 52:54:00:c5:10:01), most in 10 s: 64, from 37.7131 s (switch-a2 power restored), most in 1 s: 28 · pass.
- switch-a2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 310 frames (155 from 52:54:00:b7:47:01, 155 from 52:54:00:f9:ee:01), most in 10 s: 56, from 0.519403 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 310 frames (155 from 52:54:00:b7:47:01, 155 from 52:54:00:f9:ee:01), most in 10 s: 56, from 0.519399 s (quiet window), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.496643 to 66.9573 s, switch-a2 -0.468933 to 66.9906 s, switch-b1 -0.431317 to 67.0186 s, switch-b2 -0.397409 to 67.0497 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.078 | test | power-loss-a-secondary started in lab two-pair-strict |
| -0.522 | state | lab state before the test, try 1: pass |
| -0.497 | switch-a1 log | script,info networka power-loss-a-secondary start |
| -0.469 | switch-a2 log | script,info networka power-loss-a-secondary start |
| -0.431 | switch-b1 log | script,info networka power-loss-a-secondary start |
| -0.397 | switch-b2 log | script,info networka power-loss-a-secondary start |
| -0.391 | switch log | marker 'networka power-loss-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.124 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.124 | state | All four switches run with spanning tree off. pass |
| -0.124 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.124 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.124 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.124 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.110 | capture | started at host1:bond0 |
| -0.110 | capture | started at host1:eth1 |
| -0.110 | capture | started at host1:eth2 |
| -0.110 | capture | started at host1:via-secondaries |
| -0.110 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.059 | capture | started at switch-b2:eth2 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.926 | quiet window | clean |
| 3.927 | step | Baseline |
| 7.927 | step | switch-a2 power lost |
| 8.208 | power | cutting power to switch-a2 |
| 8.220 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 0 of 1 |
| 8.239 | switch-b2 log | interface,info inter-pair link down |
| 8.262 | switch-b2 log | interface,info ether3 link down |
| 8.537 | power | switch-a2 off and all data cables down |
| 8.673 | switch-a1 log | interface,info ether2 link down |
| 8.675 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.537 | step | switch-a2 power restored |
| 28.579 | power | restoring power to switch-a2 |
| 28.808 | switch-b2 log | interface,info inter-pair link up |
| 28.908 | host1-via-secondaries-to-host2 | 115 pings lost at one ping every 100 ms, traffic stopped for 11.856 to 12.064 s, request absent at destination; lost requests seen at host1:eth1 0 of 115, host1:eth2 115 of 115, host2:eth1 0 of 115, host2:eth2 24 of 115, switch-b1:eth2 0 of 115, switch-b2:eth2 114 of 115 |
| 29.272 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.298 | power | switch-a2 running and all data cables up |
| 29.703 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.711 | switch-a1 log | bridge,warning "bridge" peer link down |
| 41.990 | switch-a2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fec5:1000 via rest-api |
| 46.529 | recovery | full lab state after the power loss of switch-a2: pass |
| 62.529 | step | Power recovery |
| 65.530 | steps | last step ended |
| 66.406 | state | check after the steps: pass |
| 66.406 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.406 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.406 | state | All four switches run with spanning tree off. pass |
| 66.406 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.406 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.406 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.406 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.406 | streams | measurement ended; captures wait for final replies |
| 66.922 | stopped | captures and streams stopped |
| 66.957 | switch-a1 log | script,info networka power-loss-a-secondary end |
| 66.991 | switch-a2 log | script,info networka power-loss-a-secondary end |
| 67.019 | switch-b1 log | script,info networka power-loss-a-secondary end |
| 67.050 | switch-b2 log | script,info networka power-loss-a-secondary end |
| 67.053 | switch log | marker 'networka power-loss-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
