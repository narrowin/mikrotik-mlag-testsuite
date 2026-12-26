# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208172 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209851 s | pass |
| switch-a1 power lost | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 107 at one ping every 100 ms | 11.0231 to 11.2308 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 108 at one ping every 100 ms | 11.128 to 11.336 s | fail |
| switch-a1 power restored | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.040 s.
- The new boot was detected at +15.940 s, with all lab checks passing at +17.920 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch-a1:eth1 · the test stops its switch, so it is not captured.
- switch-a2:eth1 · 208 frames (100 from 52:54:00:8c:54:01, 108 from 52:54:00:c5:10:01), most in 10 s: 76, from 38.1286 s (switch-a1 power restored), most in 1 s: 36 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 300 frames (150 from 52:54:00:b7:47:01, 150 from 52:54:00:f9:ee:01), most in 10 s: 52, from 3.14206 s (quiet window), most in 1 s: 10 · pass.
- switch-b2:eth1 · 300 frames (150 from 52:54:00:b7:47:01, 150 from 52:54:00:f9:ee:01), most in 10 s: 52, from 3.14206 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.465378 to 66.9061 s, switch-a2 -0.436162 to 66.9487 s, switch-b1 -0.41145 to 66.9841 s, switch-b2 -0.382866 to 67.0183 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.043 | test | power-loss-a-primary started in lab two-pair-strict |
| -0.497 | state | lab state before the test, try 1: pass |
| -0.465 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.436 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.411 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.383 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.382 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.123 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.123 | state | All four switches run with spanning tree off. pass |
| -0.123 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.123 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.123 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.109 | capture | started at host1:bond0 |
| -0.109 | capture | started at host1:eth1 |
| -0.109 | capture | started at host1:eth2 |
| -0.109 | capture | started at host1:via-secondaries |
| -0.109 | capture | started at host2:bond0 |
| -0.059 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b1:eth2 |
| -0.058 | capture | started at switch-b2:eth1 |
| -0.058 | capture | started at switch-b2:eth2 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.893 | quiet window | clean |
| 3.893 | step | Baseline |
| 7.894 | step | switch-a1 power lost |
| 8.179 | power | cutting power to switch-a1 |
| 8.214 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.21 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 8.214 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 0 of 1 |
| 8.261 | switch-b1 log | interface,info inter-pair link down |
| 8.536 | power | switch-a1 off and all data cables down |
| 8.781 | switch-a2 log | interface,info ether2 link down |
| 8.783 | switch-a2 log | bridge,warning "bridge" peer link down |
| 9.023 | switch-b1 log | interface,info ether3 link down |
| 28.536 | step | switch-a1 power restored |
| 28.576 | power | restoring power to switch-a1 |
| 28.722 | switch-b1 log | interface,info inter-pair link up |
| 28.790 | host2-to-host1 | 108 pings lost at one ping every 100 ms, traffic stopped for 11.128 to 11.336 s, reply absent at source; lost requests seen at host1:eth1 0 of 108, host1:eth2 108 of 108, host2:eth1 0 of 108, host2:eth2 108 of 108, switch-b1:eth2 0 of 108, switch-b2:eth2 108 of 108; lost replies seen at host1:eth1 108 of 108, host1:eth2 0 of 108, host2:eth1 24 of 108, host2:eth2 0 of 108, switch-b1:eth2 108 of 108, switch-b2:eth2 0 of 108 |
| 28.798 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 28.799 | host1-to-host2 | 107 pings lost at one ping every 100 ms, traffic stopped for 11.023 to 11.231 s, request absent at destination; lost requests seen at host1:eth1 107 of 107, host1:eth2 0 of 107, host2:eth1 23 of 107, host2:eth2 0 of 107, switch-b1:eth2 107 of 107, switch-b2:eth2 0 of 107 |
| 29.051 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.302 | power | switch-a1 running and all data cables up |
| 33.805 | switch-a2 log | bridge,warning "bridge" peer link down |
| 46.496 | recovery | full lab state after the power loss of switch-a1: pass |
| 62.496 | step | Power recovery |
| 65.497 | steps | last step ended |
| 66.367 | state | check after the steps: pass |
| 66.367 | state | All four switches run RouterOS 7.26rc4. pass |
| 66.367 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 66.367 | state | All four switches run with spanning tree off. pass |
| 66.367 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 66.367 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 66.367 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 66.367 | state | Both cables of every host are eligible in its LACP bond. pass |
| 66.367 | streams | measurement ended; captures wait for final replies |
| 66.882 | stopped | captures and streams stopped |
| 66.906 | switch-a1 log | script,info networka power-loss-a-primary end |
| 66.949 | switch-a2 log | script,info networka power-loss-a-primary end |
| 66.984 | switch-b1 log | script,info networka power-loss-a-primary end |
| 67.018 | switch-b2 log | script,info networka power-loss-a-primary end |
| 67.029 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
