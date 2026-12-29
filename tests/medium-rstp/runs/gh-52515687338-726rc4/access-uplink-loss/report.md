# PASS — access-uplink-loss

Disconnect both access uplink cables and measure traffic recovery with RSTP after each cable returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.211272 s | pass |
| Disconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 1 s | 1 at one ping every 100 ms | 0 to 0.211476 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.209001 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 18 at one ping every 100 ms | 1.46189 to 1.56589 s | pass |
| Reconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 18 at one ping every 100 ms | 1.46189 to 1.56589 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 18 at one ping every 100 ms | 1.47789 to 1.58188 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 4 s | 18 at one ping every 100 ms | 1.47788 to 1.58189 s | pass |
| Verify the single restored cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 31 at one ping every 100 ms | 3.12001 to 3.32802 s | pass |
| Reconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 31 at one ping every 100 ms | 3.12 to 3.32802 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 31 at one ping every 100 ms | 3.12001 to 3.32802 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Cable restoration · Reconnect the secondary access uplink cable

Carrier was confirmed down at 16.206 s and the up action started at 22.224 s, an interval of 6.018 s. The restoration limit starts at confirmed carrier up at 22.229 s.

| Stream | Pings sent with carrier down | Pings delivered | Initial recovery during the up step |
| --- | --- | --- | --- |
| host1:eth1 → host2:bond0 | 57 | 0 | 1.46189 to 1.56589 s |
| host2:bond0 → host1:eth1 | 57 | 0 | 1.46189 to 1.56589 s |
| host1:via-switch1 → host2:bond0 | 58 | 0 | 1.47789 to 1.58188 s |
| host1:via-switch2 → host2:bond0 | 58 | 0 | 1.47788 to 1.58189 s |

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
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Path check · Verify the single restored cable

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 456 frames (228 from 52:54:00:7d:fd:01, 228 from 52:54:00:82:df:01), most in 10 s: 74, from 15.5444 s (Disconnect the primary access uplink cable), most in 1 s: 26 · pass.
- switch2:eth1 · 456 frames (228 from 52:54:00:7d:fd:01, 228 from 52:54:00:82:df:01), most in 10 s: 74, from 15.5444 s (Disconnect the primary access uplink cable), most in 1 s: 26 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 88 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 88 samples, 0 unreachable, longest interval 1.00043 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.181 | 3.819 | 193 | 142 |
| switch1 | ether2 | -0.181 | 3.819 | 27 | 26 |
| switch1 | ether3 | -0.181 | 3.819 | 126 | 50 |
| switch1 | ether4 | -0.181 | 3.819 | 54 | 119 |
| switch1 | access-switch | -0.181 | 3.819 | 126 | 50 |
| switch1 | host2 | -0.181 | 3.819 | 54 | 119 |
| switch1 | lo | -0.181 | 3.819 | 1 | 1 |
| switch1 | mgmt | -0.181 | 3.819 | 195 | 143 |
| switch2 | ether1 | -0.181 | 3.819 | 193 | 148 |
| switch2 | ether2 | -0.181 | 3.819 | 26 | 27 |
| switch2 | ether3 | -0.181 | 3.819 | 52 | 124 |
| switch2 | ether4 | -0.181 | 3.819 | 128 | 45 |
| switch2 | access-switch | -0.181 | 3.819 | 52 | 124 |
| switch2 | host2 | -0.181 | 3.819 | 128 | 45 |
| switch2 | lo | -0.181 | 3.819 | 1 | 1 |
| switch2 | mgmt | -0.181 | 3.819 | 195 | 149 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.819 | 7.819 | 32 | 29 |
| switch1 | ether2 | 3.819 | 7.819 | 10 | 11 |
| switch1 | ether3 | 3.819 | 7.819 | 124 | 44 |
| switch1 | ether4 | 3.819 | 7.819 | 44 | 122 |
| switch1 | access-switch | 3.819 | 7.819 | 124 | 44 |
| switch1 | host2 | 3.819 | 7.819 | 44 | 122 |
| switch1 | mgmt | 3.819 | 7.819 | 32 | 29 |
| switch2 | ether1 | 3.819 | 7.819 | 32 | 31 |
| switch2 | ether2 | 3.819 | 7.819 | 11 | 10 |
| switch2 | ether3 | 3.819 | 7.819 | 46 | 124 |
| switch2 | ether4 | 3.819 | 7.819 | 124 | 45 |
| switch2 | access-switch | 3.819 | 7.819 | 46 | 124 |
| switch2 | host2 | 3.819 | 7.819 | 124 | 45 |
| switch2 | mgmt | 3.819 | 7.819 | 32 | 31 |

**Disconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.819 | 15.819 | 67 | 57 |
| switch1 | ether2 | 7.819 | 15.819 | 238 | 20 |
| switch1 | ether3 | 7.819 | 15.819 | 10 | 3 |
| switch1 | ether4 | 7.819 | 15.819 | 10 | 240 |
| switch1 | access-switch | 7.819 | 15.819 | 10 | 3 |
| switch1 | host2 | 7.819 | 15.819 | 10 | 240 |
| switch1 | mgmt | 7.819 | 15.819 | 67 | 56 |
| switch2 | ether1 | 7.819 | 15.819 | 73 | 61 |
| switch2 | ether2 | 7.819 | 15.819 | 20 | 238 |
| switch2 | ether3 | 7.819 | 15.819 | 308 | 313 |
| switch2 | ether4 | 7.819 | 15.819 | 313 | 85 |
| switch2 | access-switch | 7.819 | 15.819 | 308 | 313 |
| switch2 | host2 | 7.819 | 15.819 | 313 | 85 |
| switch2 | mgmt | 7.819 | 15.819 | 73 | 61 |

**Disconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.819 | 21.819 | 47 | 44 |
| switch1 | ether2 | 15.819 | 21.819 | 79 | 15 |
| switch1 | ether4 | 15.819 | 21.819 | 6 | 69 |
| switch1 | host2 | 15.819 | 21.819 | 6 | 69 |
| switch1 | mgmt | 15.819 | 21.819 | 47 | 44 |
| switch2 | ether1 | 15.819 | 21.819 | 49 | 46 |
| switch2 | ether2 | 15.819 | 21.819 | 15 | 79 |
| switch2 | ether3 | 15.819 | 21.819 | 13 | 13 |
| switch2 | ether4 | 15.819 | 21.819 | 18 | 8 |
| switch2 | access-switch | 15.819 | 21.819 | 13 | 13 |
| switch2 | host2 | 15.819 | 21.819 | 18 | 8 |
| switch2 | mgmt | 15.819 | 21.819 | 48 | 44 |

**Reconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 21.819 | 29.819 | 72 | 61 |
| switch1 | ether2 | 21.819 | 29.819 | 217 | 34 |
| switch1 | ether4 | 21.819 | 29.819 | 7 | 195 |
| switch1 | host2 | 21.819 | 29.819 | 7 | 195 |
| switch1 | mgmt | 21.819 | 29.819 | 71 | 60 |
| switch2 | ether1 | 21.819 | 29.819 | 93 | 60 |
| switch2 | ether2 | 21.819 | 29.819 | 34 | 217 |
| switch2 | ether3 | 21.819 | 29.819 | 236 | 239 |
| switch2 | ether4 | 21.819 | 29.819 | 232 | 64 |
| switch2 | access-switch | 21.819 | 29.819 | 236 | 239 |
| switch2 | host2 | 21.819 | 29.819 | 232 | 64 |
| switch2 | mgmt | 21.819 | 29.819 | 93 | 60 |

**Verify the single restored cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 29.819 | 33.819 | 33 | 28 |
| switch1 | ether2 | 29.819 | 33.819 | 131 | 18 |
| switch1 | ether4 | 29.819 | 33.819 | 8 | 121 |
| switch1 | host2 | 29.819 | 33.819 | 8 | 121 |
| switch1 | lo | 29.819 | 33.819 | 1 | 1 |
| switch1 | mgmt | 29.819 | 33.819 | 35 | 30 |
| switch2 | ether1 | 29.819 | 33.819 | 37 | 32 |
| switch2 | ether2 | 29.819 | 33.819 | 18 | 131 |
| switch2 | ether3 | 29.819 | 33.819 | 169 | 166 |
| switch2 | ether4 | 29.819 | 33.819 | 169 | 43 |
| switch2 | access-switch | 29.819 | 33.819 | 169 | 166 |
| switch2 | host2 | 29.819 | 33.819 | 169 | 43 |
| switch2 | lo | 29.819 | 33.819 | 1 | 1 |
| switch2 | mgmt | 29.819 | 33.819 | 39 | 34 |

**Reconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.819 | 83.819 | 452 | 372 |
| switch1 | ether2 | 33.819 | 83.819 | 148 | 133 |
| switch1 | ether3 | 33.819 | 83.819 | 1419 | 508 |
| switch1 | ether4 | 33.819 | 83.819 | 503 | 1488 |
| switch1 | access-switch | 33.819 | 83.819 | 1419 | 508 |
| switch1 | host2 | 33.819 | 83.819 | 503 | 1488 |
| switch1 | lo | 33.819 | 83.819 | 1 | 1 |
| switch1 | mgmt | 33.819 | 83.819 | 453 | 373 |
| switch2 | ether1 | 33.819 | 83.819 | 422 | 374 |
| switch2 | ether2 | 33.819 | 83.819 | 133 | 148 |
| switch2 | ether3 | 33.819 | 83.819 | 552 | 1503 |
| switch2 | ether4 | 33.819 | 83.819 | 1503 | 534 |
| switch2 | access-switch | 33.819 | 83.819 | 552 | 1503 |
| switch2 | host2 | 33.819 | 83.819 | 1503 | 534 |
| switch2 | lo | 33.819 | 83.819 | 1 | 1 |
| switch2 | mgmt | 33.819 | 83.819 | 424 | 376 |

**Verify recovery with both cables**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 83.819 | 86.819 | 23 | 22 |
| switch1 | ether2 | 83.819 | 86.819 | 8 | 8 |
| switch1 | ether3 | 83.819 | 86.819 | 91 | 32 |
| switch1 | ether4 | 83.819 | 86.819 | 32 | 90 |
| switch1 | access-switch | 83.819 | 86.819 | 91 | 32 |
| switch1 | host2 | 83.819 | 86.819 | 32 | 90 |
| switch1 | mgmt | 83.819 | 86.819 | 23 | 22 |
| switch2 | ether1 | 83.819 | 86.819 | 24 | 23 |
| switch2 | ether2 | 83.819 | 86.819 | 8 | 8 |
| switch2 | ether3 | 83.819 | 86.819 | 33 | 91 |
| switch2 | ether4 | 83.819 | 86.819 | 91 | 33 |
| switch2 | access-switch | 83.819 | 86.819 | 33 | 91 |
| switch2 | host2 | 83.819 | 86.819 | 91 | 33 |
| switch2 | mgmt | 83.819 | 86.819 | 24 | 23 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.400 | test | access-uplink-loss started in lab medium-mlag-rstp |
| -0.644 | state | lab state before the test, try 1: pass |
| -0.610 | access-switch log | script,info networka access-uplink-loss start |
| -0.574 | switch1 log | script,info networka access-uplink-loss start |
| -0.530 | switch2 log | script,info networka access-uplink-loss start |
| -0.526 | switch log | marker 'networka access-uplink-loss start' written on access-switch, switch1, switch2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.182 | state | All three switches run RSTP. pass |
| -0.182 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.182 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| -0.182 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.182 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.182 | state | watching MLAG state on switch1, switch2 |
| -0.181 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.068 | capture | started at access-switch:eth1 |
| -0.068 | capture | started at access-switch:eth2 |
| -0.067 | capture | started at host1:eth1 |
| -0.067 | capture | started at host1:via-switch1 |
| -0.067 | capture | started at host1:via-switch2 |
| -0.067 | capture | started at host2:bond0 |
| -0.067 | capture | started at host2:eth1 |
| -0.067 | capture | started at host2:eth2 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch1:eth2 |
| -0.067 | capture | started at switch2:eth1 |
| -0.067 | capture | started at switch2:eth2 |
| -0.013 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.010 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.006 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.565 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.565 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.565 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.565 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.565 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.565 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.102 | quiet window | clean |
| 4.102 | step | Baseline |
| 4.566 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.566 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.566 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.102 | step | Disconnect the primary access uplink cable |
| 8.139 | cable | access-switch:eth1 set down |
| 8.139 | cable | access-switch:eth1 down at both ends |
| 8.203 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.203 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.211 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.207 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.215 | switch1 log | interface,info access-switch link down |
| 8.450 | access-switch log | interface,info ether2 link down |
| 8.491 | switch1 log | interface,info ether3 link down |
| 8.769 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.769 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.769 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.765 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.765 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.766 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.766 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.765 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.765 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.765 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.765 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.184 | state | Disconnect the primary access uplink cable pass |
| 16.184 | step | Disconnect the secondary access uplink cable |
| 16.203 | host1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 73, access-switch:eth2 0 of 73, host2:eth1 0 of 73, host2:eth2 0 of 73, switch1:eth1 0 of 73, switch2:eth1 0 of 73 |
| 16.204 | host2-to-host1 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.487 to 7.696 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 73, access-switch:eth2 0 of 73, host2:eth1 73 of 73, host2:eth2 0 of 73, switch1:eth1 73 of 73, switch2:eth1 73 of 73 |
| 16.206 | cable | access-switch:eth2 set down |
| 16.206 | cable | access-switch:eth2 down at both ends |
| 16.219 | host1-via-switch1-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 73, access-switch:eth2 0 of 73, host2:eth1 0 of 73, host2:eth2 0 of 73, switch1:eth1 0 of 73, switch2:eth1 0 of 73 |
| 16.219 | host1-via-switch2-to-host2 | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 73, access-switch:eth2 0 of 73, host2:eth1 0 of 73, host2:eth2 0 of 73, switch1:eth1 0 of 73, switch2:eth1 0 of 73 |
| 16.246 | switch2 log | interface,info access-switch link down |
| 16.290 | access-switch log | interface,info uplink link down |
| 16.292 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.461 | access-switch log | interface,info ether3 link down |
| 16.822 | switch2 log | interface,info ether3 link down |
| 22.206 | step | Reconnect the secondary access uplink cable |
| 22.229 | cable | access-switch:eth2 set up |
| 22.229 | cable | access-switch:eth2 up at both ends |
| 22.230 | access-switch log | interface,info uplink link up |
| 22.233 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.233 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 22.233 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 22.233 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.296 | switch2 log | interface,info access-switch link up |
| 22.299 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.299 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 22.299 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.299 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.476 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 22.822 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.328 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.328 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.328 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.328 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 2000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.328 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorDesignated |
| 23.769 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.769 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.769 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.769 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.769 | access-switch log | bridge,stp uplink:0  becomes Root |
| 23.769 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 23.769 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.769 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.769 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 23.769 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.770 | access-switch log | bridge,stp uplink:0  learning |
| 23.770 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.770 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.770 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.770 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 23.770 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.770 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.770 | switch2 log | bridge,stp access-switch:0  learning |
| 23.770 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.770 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.770 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.770 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.770 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.770 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 22000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 23.771 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.771 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 24.627 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 24.628 | host2-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 2 of 3, host2:eth1 3 of 3, host2:eth2 0 of 3, switch1:eth1 3 of 3, switch2:eth1 3 of 3 |
| 24.643 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 24.643 | host1-via-switch2-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 25.328 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.328 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.328 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.328 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.328 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 22000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.328 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 25.769 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.769 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.769 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.330 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 26.765 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.765 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.766 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.766 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.766 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.765 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.765 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.350 | state | Reconnect the secondary access uplink cable pass |
| 30.350 | step | Verify the single restored cable |
| 31.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.765 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.765 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.765 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.765 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.765 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.350 | step | Reconnect the primary access uplink cable |
| 34.372 | cable | access-switch:eth1 set up |
| 34.372 | cable | access-switch:eth1 up at both ends |
| 34.394 | switch1 log | interface,info access-switch link up |
| 34.397 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 34.397 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.397 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 34.397 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.397 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.397 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 34.403 | host1-to-host2 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.328 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 31, access-switch:eth2 31 of 31, host2:eth1 0 of 31, host2:eth2 31 of 31, switch1:eth1 0 of 31, switch2:eth1 0 of 31; lost replies seen at access-switch:eth1 0 of 31, access-switch:eth2 0 of 31, host2:eth1 31 of 31, host2:eth2 0 of 31, switch1:eth1 0 of 31, switch2:eth1 0 of 31 |
| 34.403 | host2-to-host1 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.328 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 31, access-switch:eth2 0 of 31, host2:eth1 31 of 31, host2:eth2 0 of 31, switch1:eth1 0 of 31, switch2:eth1 0 of 31 |
| 34.419 | host1-via-switch1-to-host2 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.328 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 6 of 31, access-switch:eth2 25 of 31, host2:eth1 0 of 31, host2:eth2 25 of 31, switch1:eth1 0 of 31, switch2:eth1 0 of 31; lost replies seen at access-switch:eth1 0 of 31, access-switch:eth2 0 of 31, host2:eth1 25 of 31, host2:eth2 0 of 31, switch1:eth1 0 of 31, switch2:eth1 0 of 31 |
| 34.480 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.488 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 35.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.575 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 37.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.576 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.576 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 37.576 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.576 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 37.576 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 37.576 | switch1 log | bridge,stp access-switch:0  learning |
| 37.576 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 37.577 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.577 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.577 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 37.577 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 37.578 | switch1 log | bridge,stp access-switch:0  forwarding |
| 37.578 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 37.578 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 37.578 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 37.578 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.574 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.574 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.764 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 40.574 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 40.574 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 41.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.567 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.567 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.567 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.574 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.574 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 57.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.574 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.574 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 59.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 61.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 63.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 65.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 67.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 69.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 71.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 73.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 75.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 77.566 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.566 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.566 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 79.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 81.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 83.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 84.373 | step | Verify recovery with both cables |
| 85.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 87.373 | state | MLAG-state sampling stopped |
| 87.373 | steps | last step ended |
| 87.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 88.326 | state | check after the steps: pass |
| 88.326 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 88.326 | state | All three switches run RSTP. pass |
| 88.326 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 88.326 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| 88.326 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 88.326 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 88.326 | streams | measurement ended; captures wait for final replies |
| 88.841 | stopped | captures and streams stopped |
| 88.875 | access-switch log | script,info networka access-uplink-loss end |
| 88.907 | switch1 log | script,info networka access-uplink-loss end |
| 88.943 | switch2 log | script,info networka access-uplink-loss end |
| 88.952 | switch log | marker 'networka access-uplink-loss end' written on access-switch, switch1, switch2 |
