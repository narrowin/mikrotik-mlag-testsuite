# PASS — access-uplink-loss

Disconnect both access uplink cables and measure traffic recovery with RSTP after each cable returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 1 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 18 at one ping every 100 ms | 1.63052 to 1.73453 s | pass |
| Reconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 18 at one ping every 100 ms | 1.66252 to 1.76654 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 18 at one ping every 100 ms | 1.65454 to 1.75853 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 4 s | 18 at one ping every 100 ms | 1.66253 to 1.76654 s | pass |
| Verify the single restored cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 29 at one ping every 100 ms | 2.91199 to 3.12001 s | pass |
| Reconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 30 at one ping every 100 ms | 3.01602 to 3.224 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 30 at one ping every 100 ms | 3.0156 to 3.21988 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Cable restoration · Reconnect the secondary access uplink cable

Carrier was confirmed down at 16.134 s and the up action started at 22.148 s, an interval of 6.013 s. The restoration limit starts at confirmed carrier up at 22.151 s.

| Stream | Pings sent with carrier down | Pings delivered | Initial recovery during the up step |
| --- | --- | --- | --- |
| host1:eth1 → host2:bond0 | 58 | 0 | 1.63052 to 1.73453 s |
| host2:bond0 → host1:eth1 | 57 | 0 | 1.66252 to 1.76654 s |
| host1:via-switch1 → host2:bond0 | 58 | 0 | 1.65454 to 1.75853 s |
| host1:via-switch2 → host2:bond0 | 57 | 0 | 1.66253 to 1.76654 s |

**Disconnect the primary access uplink cable state** · pass
- The access switch can use the bond member to switch2. · pass

**Reconnect the secondary access uplink cable state** · pass
- The access uplink forwards over its eligible bond member to switch2. · pass

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Path check · Verify the single restored cable

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 460 frames (230 from 52:54:00:04:9f:01, 230 from 52:54:00:b1:02:01), most in 10 s: 82, from 14.8464 s (Disconnect the primary access uplink cable), most in 1 s: 36 · pass.
- switch2:eth1 · 460 frames (230 from 52:54:00:04:9f:01, 230 from 52:54:00:b1:02:01), most in 10 s: 82, from 14.8464 s (Disconnect the primary access uplink cable), most in 1 s: 36 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 88 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 88 samples, 0 unreachable, longest interval 1.00016 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.278 | 3.722 | 92 | 76 |
| switch1 | ether2 | -0.278 | 3.722 | 22 | 20 |
| switch1 | ether3 | -0.278 | 3.722 | 123 | 47 |
| switch1 | ether4 | -0.278 | 3.722 | 51 | 114 |
| switch1 | access-switch | -0.278 | 3.722 | 123 | 47 |
| switch1 | host2 | -0.278 | 3.722 | 51 | 114 |
| switch1 | lo | -0.278 | 3.722 | 1 | 1 |
| switch1 | mgmt | -0.278 | 3.722 | 94 | 77 |
| switch2 | ether1 | -0.278 | 3.723 | 166 | 127 |
| switch2 | ether2 | -0.278 | 3.723 | 23 | 24 |
| switch2 | ether3 | -0.278 | 3.723 | 47 | 120 |
| switch2 | ether4 | -0.278 | 3.723 | 124 | 43 |
| switch2 | access-switch | -0.278 | 3.723 | 47 | 120 |
| switch2 | host2 | -0.278 | 3.723 | 124 | 43 |
| switch2 | lo | -0.278 | 3.723 | 1 | 1 |
| switch2 | mgmt | -0.278 | 3.723 | 168 | 129 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.722 | 7.722 | 34 | 31 |
| switch1 | ether2 | 3.722 | 7.722 | 9 | 9 |
| switch1 | ether3 | 3.722 | 7.722 | 126 | 44 |
| switch1 | ether4 | 3.722 | 7.722 | 45 | 122 |
| switch1 | access-switch | 3.722 | 7.722 | 126 | 44 |
| switch1 | host2 | 3.722 | 7.722 | 45 | 122 |
| switch1 | mgmt | 3.722 | 7.722 | 34 | 31 |
| switch2 | ether1 | 3.723 | 7.723 | 32 | 31 |
| switch2 | ether2 | 3.723 | 7.723 | 9 | 9 |
| switch2 | ether3 | 3.723 | 7.723 | 44 | 123 |
| switch2 | ether4 | 3.723 | 7.723 | 124 | 45 |
| switch2 | access-switch | 3.723 | 7.723 | 44 | 123 |
| switch2 | host2 | 3.723 | 7.723 | 124 | 45 |
| switch2 | mgmt | 3.723 | 7.723 | 32 | 31 |

**Disconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.722 | 15.722 | 69 | 57 |
| switch1 | ether2 | 7.722 | 15.722 | 243 | 21 |
| switch1 | ether3 | 7.722 | 15.722 | 11 | 4 |
| switch1 | ether4 | 7.722 | 15.722 | 10 | 239 |
| switch1 | access-switch | 7.722 | 15.722 | 11 | 4 |
| switch1 | host2 | 7.722 | 15.722 | 10 | 239 |
| switch1 | mgmt | 7.722 | 15.722 | 69 | 57 |
| switch2 | ether1 | 7.723 | 15.723 | 72 | 61 |
| switch2 | ether2 | 7.723 | 15.723 | 21 | 243 |
| switch2 | ether3 | 7.723 | 15.723 | 311 | 314 |
| switch2 | ether4 | 7.723 | 15.723 | 313 | 84 |
| switch2 | access-switch | 7.723 | 15.723 | 311 | 314 |
| switch2 | host2 | 7.723 | 15.723 | 313 | 84 |
| switch2 | mgmt | 7.723 | 15.723 | 72 | 60 |

**Disconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.722 | 21.722 | 48 | 46 |
| switch1 | ether2 | 15.722 | 21.722 | 79 | 14 |
| switch1 | ether4 | 15.722 | 21.722 | 5 | 71 |
| switch1 | host2 | 15.722 | 21.722 | 5 | 71 |
| switch1 | mgmt | 15.722 | 21.722 | 48 | 46 |
| switch2 | ether1 | 15.723 | 21.723 | 48 | 44 |
| switch2 | ether2 | 15.723 | 21.723 | 14 | 79 |
| switch2 | ether3 | 15.723 | 21.723 | 17 | 16 |
| switch2 | ether4 | 15.723 | 21.723 | 21 | 10 |
| switch2 | access-switch | 15.723 | 21.723 | 17 | 16 |
| switch2 | host2 | 15.723 | 21.723 | 21 | 10 |
| switch2 | mgmt | 15.723 | 21.723 | 48 | 44 |

**Reconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 21.722 | 29.722 | 74 | 57 |
| switch1 | ether2 | 21.722 | 29.722 | 222 | 40 |
| switch1 | ether4 | 21.722 | 29.722 | 8 | 195 |
| switch1 | host2 | 21.722 | 29.722 | 8 | 195 |
| switch1 | mgmt | 21.722 | 29.722 | 73 | 56 |
| switch2 | ether1 | 21.723 | 29.723 | 95 | 60 |
| switch2 | ether2 | 21.723 | 29.723 | 40 | 222 |
| switch2 | ether3 | 21.723 | 29.723 | 240 | 239 |
| switch2 | ether4 | 21.723 | 29.723 | 230 | 62 |
| switch2 | access-switch | 21.723 | 29.723 | 240 | 239 |
| switch2 | host2 | 21.723 | 29.723 | 230 | 62 |
| switch2 | mgmt | 21.723 | 29.723 | 94 | 59 |

**Verify the single restored cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 29.722 | 33.722 | 34 | 31 |
| switch1 | ether2 | 29.722 | 33.722 | 129 | 17 |
| switch1 | ether4 | 29.722 | 33.722 | 8 | 120 |
| switch1 | host2 | 29.722 | 33.722 | 8 | 120 |
| switch1 | lo | 29.722 | 33.722 | 1 | 1 |
| switch1 | mgmt | 29.722 | 33.722 | 36 | 33 |
| switch2 | ether1 | 29.723 | 33.723 | 36 | 31 |
| switch2 | ether2 | 29.723 | 33.723 | 17 | 129 |
| switch2 | ether3 | 29.723 | 33.723 | 167 | 164 |
| switch2 | ether4 | 29.723 | 33.723 | 167 | 43 |
| switch2 | access-switch | 29.723 | 33.723 | 167 | 164 |
| switch2 | host2 | 29.723 | 33.723 | 167 | 43 |
| switch2 | lo | 29.723 | 33.723 | 1 | 1 |
| switch2 | mgmt | 29.723 | 33.723 | 38 | 33 |

**Reconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.722 | 83.722 | 447 | 364 |
| switch1 | ether2 | 33.722 | 83.722 | 152 | 133 |
| switch1 | ether3 | 33.722 | 83.722 | 1418 | 510 |
| switch1 | ether4 | 33.722 | 83.722 | 503 | 1487 |
| switch1 | access-switch | 33.722 | 83.722 | 1418 | 510 |
| switch1 | host2 | 33.722 | 83.722 | 503 | 1487 |
| switch1 | lo | 33.722 | 83.722 | 1 | 1 |
| switch1 | mgmt | 33.722 | 83.722 | 448 | 364 |
| switch2 | ether1 | 33.723 | 83.723 | 421 | 381 |
| switch2 | ether2 | 33.723 | 83.723 | 133 | 152 |
| switch2 | ether3 | 33.723 | 83.723 | 555 | 1500 |
| switch2 | ether4 | 33.723 | 83.723 | 1504 | 533 |
| switch2 | access-switch | 33.723 | 83.723 | 555 | 1500 |
| switch2 | host2 | 33.723 | 83.723 | 1504 | 533 |
| switch2 | lo | 33.723 | 83.723 | 1 | 1 |
| switch2 | mgmt | 33.723 | 83.723 | 423 | 382 |

**Verify recovery with both cables**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 83.722 | 86.722 | 25 | 23 |
| switch1 | ether2 | 83.722 | 86.722 | 6 | 6 |
| switch1 | ether3 | 83.722 | 86.722 | 91 | 32 |
| switch1 | ether4 | 83.722 | 86.722 | 32 | 90 |
| switch1 | access-switch | 83.722 | 86.722 | 91 | 32 |
| switch1 | host2 | 83.722 | 86.722 | 32 | 90 |
| switch1 | mgmt | 83.722 | 86.722 | 25 | 23 |
| switch2 | ether1 | 83.723 | 86.723 | 24 | 23 |
| switch2 | ether2 | 83.723 | 86.723 | 6 | 6 |
| switch2 | ether3 | 83.723 | 86.723 | 31 | 88 |
| switch2 | ether4 | 83.723 | 86.723 | 88 | 31 |
| switch2 | access-switch | 83.723 | 86.723 | 31 | 88 |
| switch2 | host2 | 83.723 | 86.723 | 88 | 31 |
| switch2 | mgmt | 83.723 | 86.723 | 24 | 23 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.460 | test | access-uplink-loss started in lab medium-mlag-rstp |
| -0.740 | state | lab state before the test, try 1: pass |
| -0.711 | access-switch log | script,info networka access-uplink-loss start |
| -0.666 | switch1 log | script,info networka access-uplink-loss start |
| -0.632 | switch2 log | script,info networka access-uplink-loss start |
| -0.622 | switch log | marker 'networka access-uplink-loss start' written on access-switch, switch1, switch2 |
| -0.525 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.525 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.525 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.279 | state | check before the steps: pass |
| -0.279 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.279 | state | All three switches run RSTP. pass |
| -0.279 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.279 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| -0.279 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.279 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.278 | state | watching MLAG state on switch1, switch2 |
| -0.278 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.278 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.115 | capture | started at access-switch:eth1 |
| -0.115 | capture | started at access-switch:eth2 |
| -0.115 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:via-switch1 |
| -0.114 | capture | started at host1:via-switch2 |
| -0.114 | capture | started at host2:bond0 |
| -0.114 | capture | started at host2:eth1 |
| -0.114 | capture | started at host2:eth2 |
| -0.114 | capture | started at switch1:eth2 |
| -0.114 | capture | started at switch2:eth2 |
| -0.064 | capture | started at switch1:eth1 |
| -0.064 | capture | started at switch2:eth1 |
| -0.011 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.008 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.478 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.478 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.478 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.478 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.478 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.478 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.045 | quiet window | clean |
| 4.045 | step | Baseline |
| 5.478 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.478 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.478 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.478 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.478 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.478 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.045 | step | Disconnect the primary access uplink cable |
| 8.071 | cable | access-switch:eth1 set down |
| 8.071 | cable | access-switch:eth1 down at both ends |
| 8.089 | switch1 log | interface,info access-switch link down |
| 8.634 | switch1 log | interface,info ether3 link down |
| 8.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.987 | access-switch log | interface,info ether2 link down |
| 9.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.858 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.858 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.117 | state | Disconnect the primary access uplink cable pass |
| 16.117 | step | Disconnect the secondary access uplink cable |
| 16.134 | cable | access-switch:eth2 set down |
| 16.134 | cable | access-switch:eth2 down at both ends |
| 16.177 | access-switch log | interface,info uplink link down |
| 16.180 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.190 | host1-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 74, access-switch:eth2 0 of 74, host2:eth1 0 of 74, host2:eth2 0 of 74, switch1:eth1 0 of 74, switch2:eth1 0 of 74 |
| 16.214 | host1-via-switch1-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 74, access-switch:eth2 0 of 74, host2:eth1 0 of 74, host2:eth2 0 of 74, switch1:eth1 0 of 74, switch2:eth1 0 of 74 |
| 16.222 | host2-to-host1 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 74, access-switch:eth2 0 of 74, host2:eth1 74 of 74, host2:eth2 0 of 74, switch1:eth1 74 of 74, switch2:eth1 74 of 74 |
| 16.222 | host1-via-switch2-to-host2 | 74 pings lost at one ping every 100 ms, traffic stopped for 7.592 to 7.8 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 74, access-switch:eth2 0 of 74, host2:eth1 0 of 74, host2:eth2 0 of 74, switch1:eth1 0 of 74, switch2:eth1 0 of 74 |
| 16.227 | switch2 log | interface,info access-switch link down |
| 16.999 | switch2 log | interface,info ether3 link down |
| 17.000 | access-switch log | interface,info ether3 link down |
| 22.134 | step | Reconnect the secondary access uplink cable |
| 22.151 | cable | access-switch:eth2 set up |
| 22.151 | cable | access-switch:eth2 up at both ends |
| 22.165 | switch2 log | interface,info access-switch link up |
| 22.168 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.168 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 22.168 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.168 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.226 | access-switch log | interface,info uplink link up |
| 22.230 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.230 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 22.230 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 22.230 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.230 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.230 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 22.230 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.230 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorDesignated |
| 22.995 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.004 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.857 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.857 | access-switch log | bridge,stp uplink:0  becomes Root |
| 23.857 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 23.857 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.857 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.857 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 23.858 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.858 | access-switch log | bridge,stp uplink:0  learning |
| 23.858 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.858 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.858 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.858 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 23.858 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.858 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.858 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.858 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.858 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.858 | switch2 log | bridge,stp access-switch:0  learning |
| 23.858 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.858 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.859 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.859 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 23.859 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.860 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.860 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.860 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.860 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.860 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.869 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.869 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.869 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 24.510 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 1 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 24.534 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 1 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 24.542 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.315 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 2 of 2, switch2:eth1 2 of 2 |
| 24.542 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.315 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 25.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.867 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 25.867 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.867 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.867 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.867 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.867 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 26.857 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.857 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.860 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.860 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.860 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.858 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.283 | state | Reconnect the secondary access uplink cable pass |
| 30.283 | step | Verify the single restored cable |
| 31.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.858 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.858 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.857 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.857 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.857 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.283 | step | Reconnect the primary access uplink cable |
| 34.300 | cable | access-switch:eth1 set up |
| 34.300 | cable | access-switch:eth1 up at both ends |
| 34.377 | switch1 log | interface,info access-switch link up |
| 34.380 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 34.380 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.380 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 34.380 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.380 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 34.398 | host1-via-switch1-to-host2 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.22 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 6 of 30, access-switch:eth2 24 of 30, host2:eth1 0 of 30, host2:eth2 24 of 30, switch1:eth1 0 of 30, switch2:eth1 0 of 30; lost replies seen at access-switch:eth1 0 of 30, access-switch:eth2 0 of 30, host2:eth1 24 of 30, host2:eth2 0 of 30, switch1:eth1 0 of 30, switch2:eth1 0 of 30 |
| 34.422 | host2-to-host1 | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.224 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 30, access-switch:eth2 0 of 30, host2:eth1 30 of 30, host2:eth2 0 of 30, switch1:eth1 0 of 30, switch2:eth1 0 of 30 |
| 34.478 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 29, access-switch:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 29 of 29, switch1:eth1 0 of 29, switch2:eth1 0 of 29; lost replies seen at access-switch:eth1 0 of 29, access-switch:eth2 0 of 29, host2:eth1 29 of 29, host2:eth2 0 of 29, switch1:eth1 0 of 29, switch2:eth1 0 of 29 |
| 34.631 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.997 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 35.469 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.479 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.479 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.479 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.479 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 37.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.479 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.479 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 37.480 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.480 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 37.480 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 37.480 | switch1 log | bridge,stp access-switch:0  learning |
| 37.480 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 37.480 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 37.480 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 37.480 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.480 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.481 | switch1 log | bridge,stp access-switch:0  forwarding |
| 37.481 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 37.481 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 37.481 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 37.481 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.857 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 40.488 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 40.488 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 41.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.488 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.488 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.488 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.498 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.498 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.498 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.508 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.508 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.508 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 57.518 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.518 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.518 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 59.538 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.538 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.538 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 61.558 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.558 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.558 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 63.577 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.578 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.578 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 65.597 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.598 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.598 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 67.598 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.599 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.599 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 69.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 71.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 73.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.609 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.609 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 75.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 77.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 79.609 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.609 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.609 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 81.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 83.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 84.301 | step | Verify recovery with both cables |
| 85.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 87.301 | state | MLAG-state sampling stopped |
| 87.301 | steps | last step ended |
| 87.608 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.608 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.608 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 88.261 | state | check after the steps: pass |
| 88.261 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 88.261 | state | All three switches run RSTP. pass |
| 88.261 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 88.261 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| 88.261 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 88.261 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 88.261 | streams | measurement ended; captures wait for final replies |
| 88.779 | stopped | captures and streams stopped |
| 88.810 | access-switch log | script,info networka access-uplink-loss end |
| 88.836 | switch1 log | script,info networka access-uplink-loss end |
| 88.874 | switch2 log | script,info networka access-uplink-loss end |
| 88.880 | switch log | marker 'networka access-uplink-loss end' written on access-switch, switch1, switch2 |
