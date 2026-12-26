# FAIL — power-loss-a-primary

Withdraw all data cables of switch-a1 in its checked MLAG primary role by powering off the switch and bringing it back with a fresh boot. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step switch-a1 power restored is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power lost | host2:bond0 → host1:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.209021 s | pass |
| switch-a1 power lost | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| switch-a1 power restored | host1:bond0 → host2:bond0 | 5 s | 80 at one ping every 100 ms | 6.6594 to 6.86397 s | fail |
| switch-a1 power restored | host2:bond0 → host1:bond0 | 5 s | 79 at one ping every 100 ms | 6.55099 to 6.76 s | fail |
| switch-a1 power restored | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Power loss of switch-a1** · pass

- Data cables lost carrier and the guest was paused for 20.036 s.
- The new boot was detected at +10.754 s, with all lab checks passing at +12.436 s after power-on dispatch, against a 180 s recovery deadline.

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
- switch-a1:eth1 · the test stops its switch, so it is not captured.
- switch-a2:eth1 · 185 frames (90 from 52:54:00:5e:2c:01, 95 from 52:54:00:d0:78:01), most in 10 s: 72, from 35.4584 s (switch-a1 power restored), most in 1 s: 36 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 282 frames (141 from 52:54:00:07:75:01, 141 from 52:54:00:38:e3:01), most in 10 s: 52, from 24.5517 s (switch-a1 power lost), most in 1 s: 10 · pass.
- switch-b2:eth1 · 282 frames (141 from 52:54:00:07:75:01, 141 from 52:54:00:38:e3:01), most in 10 s: 52, from 24.5517 s (switch-a1 power lost), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.517276 to 61.4417 s, switch-a2 -0.473946 to 61.4797 s, switch-b1 -0.43809 to 61.5049 s, switch-b2 -0.394288 to 61.5327 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.072 | test | power-loss-a-primary started in lab two-pair |
| -0.547 | state | lab state before the test, try 1: pass |
| -0.517 | switch-a1 log | script,info networka power-loss-a-primary start |
| -0.474 | switch-a2 log | script,info networka power-loss-a-primary start |
| -0.438 | switch-b1 log | script,info networka power-loss-a-primary start |
| -0.394 | switch-b2 log | script,info networka power-loss-a-primary start |
| -0.386 | switch log | marker 'networka power-loss-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.135 | state | check before the steps: pass |
| -0.135 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.135 | state | All four switches run with spanning tree off. pass |
| -0.135 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.135 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.135 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.121 | capture | started at host1:bond0 |
| -0.121 | capture | started at host1:eth1 |
| -0.121 | capture | started at host1:eth2 |
| -0.121 | capture | started at host2:bond0 |
| -0.121 | capture | started at host2:eth1 |
| -0.071 | capture | started at host1:via-secondaries |
| -0.071 | capture | started at host2:eth2 |
| -0.071 | capture | started at switch-a2:eth1 |
| -0.071 | capture | started at switch-b1:eth1 |
| -0.071 | capture | started at switch-b1:eth2 |
| -0.071 | capture | started at switch-b2:eth1 |
| -0.071 | capture | started at switch-b2:eth2 |
| -0.013 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.928 | quiet window | clean |
| 3.928 | step | Baseline |
| 7.928 | step | switch-a1 power lost |
| 8.206 | power | cutting power to switch-a1 |
| 8.214 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 8.219 | switch-b1 log | interface,info inter-pair link down |
| 8.547 | power | switch-a1 off and all data cables down |
| 8.590 | switch-a2 log | interface,info ether2 link down |
| 8.592 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.853 | switch-b1 log | interface,info ether3 link down |
| 28.548 | step | switch-a1 power restored |
| 28.584 | power | restoring power to switch-a1 |
| 28.790 | switch-b1 log | interface,info inter-pair link up |
| 28.795 | host1-to-host2 | 65 pings lost at one ping every 100 ms, traffic stopped for 6.659 to 6.864 s, request absent at destination; lost requests seen at host1:eth1 65 of 65, host1:eth2 0 of 65, host2:eth1 8 of 65, host2:eth2 0 of 65, switch-b1:eth2 65 of 65, switch-b2:eth2 0 of 65 |
| 28.807 | host2-to-host1 | 64 pings lost at one ping every 100 ms, traffic stopped for 6.551 to 6.76 s, reply absent at source; lost requests seen at host1:eth1 0 of 64, host1:eth2 64 of 64, host2:eth1 0 of 64, host2:eth2 64 of 64, switch-b1:eth2 0 of 64, switch-b2:eth2 64 of 64; lost replies seen at host1:eth1 64 of 64, host1:eth2 0 of 64, host2:eth1 7 of 64, host2:eth2 0 of 64, switch-b1:eth2 64 of 64, switch-b2:eth2 0 of 64 |
| 28.859 | switch-b1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 29.328 | power | switch-a1 running and all data cables up |
| 29.590 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.587 | switch-a2 log | bridge,warning "bridge" peer link down |
| 35.662 | host1-to-host2 | 15 pings lost at one ping every 100 ms, traffic stopped for 1.456 to 1.664 s, request absent at destination; lost requests seen at host1:eth1 15 of 15, host1:eth2 0 of 15, host2:eth1 13 of 15, host2:eth2 0 of 15, switch-b1:eth2 15 of 15, switch-b2:eth2 0 of 15 |
| 35.670 | host2-to-host1 | 15 pings lost at one ping every 100 ms, traffic stopped for 1.456 to 1.664 s, reply absent at source; lost requests seen at host1:eth1 0 of 15, host1:eth2 15 of 15, host2:eth1 0 of 15, host2:eth2 15 of 15, switch-b1:eth2 0 of 15, switch-b2:eth2 15 of 15; lost replies seen at host1:eth1 15 of 15, host1:eth2 0 of 15, host2:eth1 14 of 15, host2:eth2 0 of 15, switch-b1:eth2 15 of 15, switch-b2:eth2 0 of 15 |
| 39.936 | switch-a1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe5e:2c00 via rest-api |
| 41.020 | recovery | full lab state after the power loss of switch-a1: pass |
| 57.020 | step | Power recovery |
| 60.020 | steps | last step ended |
| 60.893 | state | check after the steps: pass |
| 60.893 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 60.893 | state | All four switches run with spanning tree off. pass |
| 60.893 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 60.893 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 60.893 | state | Both cables of every host are eligible in its LACP bond. pass |
| 60.893 | streams | measurement ended; captures wait for final replies |
| 61.406 | stopped | captures and streams stopped |
| 61.442 | switch-a1 log | script,info networka power-loss-a-primary end |
| 61.480 | switch-a2 log | script,info networka power-loss-a-primary end |
| 61.505 | switch-b1 log | script,info networka power-loss-a-primary end |
| 61.533 | switch-b2 log | script,info networka power-loss-a-primary end |
| 61.538 | switch log | marker 'networka power-loss-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
