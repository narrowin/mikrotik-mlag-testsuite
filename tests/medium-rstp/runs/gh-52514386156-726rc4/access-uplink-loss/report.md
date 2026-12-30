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
| Reconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 16 at one ping every 100 ms | 1.38504 to 1.49001 s | pass |
| Reconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 16 at one ping every 100 ms | 1.38504 to 1.48902 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 16 at one ping every 100 ms | 1.39305 to 1.49701 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 4 s | 16 at one ping every 100 ms | 1.39305 to 1.49701 s | pass |
| Verify the single restored cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 37 at one ping every 100 ms | 3.74406 to 3.95202 s | pass |
| Reconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 37 at one ping every 100 ms | 3.74402 to 3.95205 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 37 at one ping every 100 ms | 3.74399 to 3.95201 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Cable restoration · Reconnect the secondary access uplink cable

Carrier was confirmed down at 16.094 s and the up action started at 22.107 s, an interval of 6.013 s. The restoration limit starts at confirmed carrier up at 22.110 s.

| Stream | Pings sent with carrier down | Pings delivered | Initial recovery during the up step |
| --- | --- | --- | --- |
| host1:eth1 → host2:bond0 | 58 | 0 | 1.38504 to 1.49001 s |
| host2:bond0 → host1:eth1 | 58 | 0 | 1.38504 to 1.48902 s |
| host1:via-switch1 → host2:bond0 | 58 | 0 | 1.39305 to 1.49701 s |
| host1:via-switch2 → host2:bond0 | 58 | 0 | 1.39305 to 1.49701 s |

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
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 458 frames (229 from 52:54:00:64:1d:01, 229 from 52:54:00:ae:e3:01), most in 10 s: 76, from 15.5318 s (Disconnect the primary access uplink cable), most in 1 s: 26 · pass.
- switch2:eth1 · 458 frames (229 from 52:54:00:64:1d:01, 229 from 52:54:00:ae:e3:01), most in 10 s: 76, from 15.5318 s (Disconnect the primary access uplink cable), most in 1 s: 26 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 88 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 88 samples, 0 unreachable, longest interval 1.00009 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.223 | 3.777 | 86 | 72 |
| switch1 | ether2 | -0.223 | 3.777 | 34 | 34 |
| switch1 | ether3 | -0.223 | 3.777 | 133 | 53 |
| switch1 | ether4 | -0.223 | 3.777 | 57 | 122 |
| switch1 | access-switch | -0.223 | 3.777 | 133 | 53 |
| switch1 | host2 | -0.223 | 3.777 | 57 | 122 |
| switch1 | lo | -0.223 | 3.777 | 1 | 1 |
| switch1 | mgmt | -0.223 | 3.777 | 88 | 73 |
| switch2 | ether1 | -0.222 | 3.778 | 205 | 152 |
| switch2 | ether2 | -0.222 | 3.778 | 36 | 36 |
| switch2 | ether3 | -0.222 | 3.778 | 54 | 127 |
| switch2 | ether4 | -0.222 | 3.778 | 131 | 50 |
| switch2 | access-switch | -0.222 | 3.778 | 54 | 127 |
| switch2 | host2 | -0.222 | 3.778 | 131 | 50 |
| switch2 | lo | -0.222 | 3.778 | 1 | 1 |
| switch2 | mgmt | -0.222 | 3.778 | 207 | 153 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.777 | 7.777 | 36 | 31 |
| switch1 | ether2 | 3.777 | 7.777 | 10 | 10 |
| switch1 | ether3 | 3.777 | 7.777 | 121 | 43 |
| switch1 | ether4 | 3.777 | 7.777 | 42 | 119 |
| switch1 | access-switch | 3.777 | 7.777 | 121 | 43 |
| switch1 | host2 | 3.777 | 7.777 | 42 | 119 |
| switch1 | mgmt | 3.777 | 7.777 | 35 | 30 |
| switch2 | ether1 | 3.778 | 7.778 | 32 | 30 |
| switch2 | ether2 | 3.778 | 7.778 | 10 | 10 |
| switch2 | ether3 | 3.778 | 7.778 | 44 | 120 |
| switch2 | ether4 | 3.778 | 7.778 | 120 | 44 |
| switch2 | access-switch | 3.778 | 7.778 | 44 | 120 |
| switch2 | host2 | 3.778 | 7.778 | 120 | 44 |
| switch2 | mgmt | 3.778 | 7.778 | 31 | 29 |

**Disconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.777 | 15.777 | 66 | 58 |
| switch1 | ether2 | 7.777 | 15.777 | 240 | 18 |
| switch1 | ether3 | 7.777 | 15.777 | 9 | 3 |
| switch1 | ether4 | 7.777 | 15.777 | 11 | 239 |
| switch1 | access-switch | 7.777 | 15.777 | 9 | 3 |
| switch1 | host2 | 7.777 | 15.777 | 11 | 239 |
| switch1 | mgmt | 7.777 | 15.777 | 66 | 58 |
| switch2 | ether1 | 7.778 | 15.778 | 73 | 62 |
| switch2 | ether2 | 7.778 | 15.778 | 18 | 240 |
| switch2 | ether3 | 7.778 | 15.778 | 311 | 312 |
| switch2 | ether4 | 7.778 | 15.778 | 313 | 85 |
| switch2 | access-switch | 7.778 | 15.778 | 311 | 312 |
| switch2 | host2 | 7.778 | 15.778 | 313 | 85 |
| switch2 | mgmt | 7.778 | 15.778 | 73 | 62 |

**Disconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.777 | 21.777 | 46 | 46 |
| switch1 | ether2 | 15.777 | 21.777 | 80 | 16 |
| switch1 | ether4 | 15.777 | 21.777 | 5 | 70 |
| switch1 | host2 | 15.777 | 21.777 | 5 | 70 |
| switch1 | mgmt | 15.777 | 21.777 | 46 | 46 |
| switch2 | ether1 | 15.778 | 21.778 | 48 | 45 |
| switch2 | ether2 | 15.778 | 21.778 | 16 | 80 |
| switch2 | ether3 | 15.778 | 21.778 | 12 | 12 |
| switch2 | ether4 | 15.778 | 21.778 | 17 | 9 |
| switch2 | access-switch | 15.778 | 21.778 | 12 | 12 |
| switch2 | host2 | 15.778 | 21.778 | 17 | 9 |
| switch2 | mgmt | 15.778 | 21.778 | 48 | 45 |

**Reconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 21.777 | 29.777 | 75 | 63 |
| switch1 | ether2 | 21.777 | 29.777 | 228 | 44 |
| switch1 | ether4 | 21.777 | 29.777 | 12 | 201 |
| switch1 | host2 | 21.777 | 29.777 | 12 | 201 |
| switch1 | lo | 21.777 | 29.777 | 1 | 1 |
| switch1 | mgmt | 21.777 | 29.777 | 77 | 65 |
| switch2 | ether1 | 21.778 | 29.778 | 93 | 58 |
| switch2 | ether2 | 21.778 | 29.778 | 44 | 228 |
| switch2 | ether3 | 21.778 | 29.778 | 260 | 261 |
| switch2 | ether4 | 21.778 | 29.778 | 255 | 66 |
| switch2 | access-switch | 21.778 | 29.778 | 260 | 261 |
| switch2 | host2 | 21.778 | 29.778 | 255 | 66 |
| switch2 | lo | 21.778 | 29.778 | 1 | 1 |
| switch2 | mgmt | 21.778 | 29.778 | 95 | 60 |

**Verify the single restored cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 29.777 | 33.777 | 35 | 32 |
| switch1 | ether2 | 29.777 | 33.777 | 124 | 10 |
| switch1 | ether4 | 29.777 | 33.777 | 4 | 118 |
| switch1 | host2 | 29.777 | 33.777 | 4 | 118 |
| switch1 | mgmt | 29.777 | 33.777 | 35 | 32 |
| switch2 | ether1 | 29.778 | 33.778 | 34 | 30 |
| switch2 | ether2 | 29.778 | 33.778 | 10 | 124 |
| switch2 | ether3 | 29.778 | 33.778 | 159 | 157 |
| switch2 | ether4 | 29.778 | 33.778 | 157 | 43 |
| switch2 | access-switch | 29.778 | 33.778 | 159 | 157 |
| switch2 | host2 | 29.778 | 33.778 | 157 | 43 |
| switch2 | mgmt | 29.778 | 33.778 | 34 | 30 |

**Reconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.777 | 83.777 | 440 | 372 |
| switch1 | ether2 | 33.777 | 83.777 | 149 | 131 |
| switch1 | ether3 | 33.777 | 83.777 | 1396 | 507 |
| switch1 | ether4 | 33.777 | 83.777 | 494 | 1480 |
| switch1 | access-switch | 33.777 | 83.777 | 1396 | 507 |
| switch1 | host2 | 33.777 | 83.777 | 494 | 1480 |
| switch1 | lo | 33.777 | 83.777 | 1 | 1 |
| switch1 | mgmt | 33.777 | 83.777 | 441 | 372 |
| switch2 | ether1 | 33.778 | 83.778 | 422 | 376 |
| switch2 | ether2 | 33.778 | 83.778 | 131 | 149 |
| switch2 | ether3 | 33.778 | 83.778 | 554 | 1492 |
| switch2 | ether4 | 33.778 | 83.778 | 1495 | 534 |
| switch2 | access-switch | 33.778 | 83.778 | 554 | 1492 |
| switch2 | host2 | 33.778 | 83.778 | 1495 | 534 |
| switch2 | lo | 33.778 | 83.778 | 1 | 1 |
| switch2 | mgmt | 33.778 | 83.778 | 423 | 376 |

**Verify recovery with both cables**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 83.777 | 86.777 | 27 | 21 |
| switch1 | ether2 | 83.777 | 86.777 | 9 | 8 |
| switch1 | ether3 | 83.777 | 86.777 | 93 | 32 |
| switch1 | ether4 | 83.777 | 86.777 | 32 | 91 |
| switch1 | access-switch | 83.777 | 86.777 | 93 | 32 |
| switch1 | host2 | 83.777 | 86.777 | 32 | 91 |
| switch1 | mgmt | 83.777 | 86.777 | 27 | 21 |
| switch2 | ether1 | 83.778 | 86.778 | 27 | 23 |
| switch2 | ether2 | 83.778 | 86.778 | 8 | 9 |
| switch2 | ether3 | 83.778 | 86.778 | 32 | 90 |
| switch2 | ether4 | 83.778 | 86.778 | 90 | 32 |
| switch2 | access-switch | 83.778 | 86.778 | 32 | 90 |
| switch2 | host2 | 83.778 | 86.778 | 90 | 32 |
| switch2 | mgmt | 83.778 | 86.778 | 27 | 23 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -36.274 | test | access-uplink-loss started in lab medium-mlag-rstp |
| -0.698 | state | lab state before the test, try 1: pass |
| -0.657 | access-switch log | script,info networka access-uplink-loss start |
| -0.613 | switch1 log | script,info networka access-uplink-loss start |
| -0.573 | switch2 log | script,info networka access-uplink-loss start |
| -0.567 | switch log | marker 'networka access-uplink-loss start' written on access-switch, switch1, switch2 |
| -0.223 | state | check before the steps: pass |
| -0.223 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.223 | state | All three switches run RSTP. pass |
| -0.223 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.223 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| -0.223 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.223 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.223 | state | watching MLAG state on switch1, switch2 |
| -0.223 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.222 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.063 | capture | started at access-switch:eth1 |
| -0.063 | capture | started at access-switch:eth2 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:via-switch1 |
| -0.063 | capture | started at host1:via-switch2 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch1:eth1 |
| -0.063 | capture | started at switch1:eth2 |
| -0.063 | capture | started at switch2:eth1 |
| -0.063 | capture | started at switch2:eth2 |
| -0.010 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.005 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.006 | quiet window | clean |
| 4.007 | step | Baseline |
| 5.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.007 | step | Disconnect the primary access uplink cable |
| 8.031 | cable | access-switch:eth1 set down |
| 8.031 | cable | access-switch:eth1 down at both ends |
| 8.068 | switch1 log | interface,info access-switch link down |
| 8.455 | access-switch log | interface,info ether2 link down |
| 8.475 | switch1 log | interface,info ether3 link down |
| 8.541 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.541 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.541 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.542 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.542 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.543 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.543 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.542 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.542 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.542 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.543 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.077 | state | Disconnect the primary access uplink cable pass |
| 16.077 | step | Disconnect the secondary access uplink cable |
| 16.094 | cable | access-switch:eth2 set down |
| 16.094 | cable | access-switch:eth2 down at both ends |
| 16.095 | access-switch log | interface,info uplink link down |
| 16.097 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.106 | switch2 log | interface,info access-switch link down |
| 16.111 | host1-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.593 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 72, access-switch:eth2 0 of 72, host2:eth1 0 of 72, host2:eth2 0 of 72, switch1:eth1 0 of 72, switch2:eth1 0 of 72 |
| 16.111 | host2-to-host1 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.591 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 72, access-switch:eth2 0 of 72, host2:eth1 72 of 72, host2:eth2 0 of 72, switch1:eth1 72 of 72, switch2:eth1 72 of 72 |
| 16.119 | host1-via-switch2-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.592 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 72, access-switch:eth2 0 of 72, host2:eth1 0 of 72, host2:eth2 0 of 72, switch1:eth1 0 of 72, switch2:eth1 0 of 72 |
| 16.119 | host1-via-switch1-to-host2 | 72 pings lost at one ping every 100 ms, traffic stopped for 7.384 to 7.592 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 72, access-switch:eth2 0 of 72, host2:eth1 0 of 72, host2:eth2 0 of 72, switch1:eth1 0 of 72, switch2:eth1 0 of 72 |
| 16.468 | access-switch log | interface,info ether3 link down |
| 16.471 | switch2 log | interface,info ether3 link down |
| 22.094 | step | Reconnect the secondary access uplink cable |
| 22.110 | cable | access-switch:eth2 set up |
| 22.110 | cable | access-switch:eth2 up at both ends |
| 22.145 | access-switch log | interface,info uplink link up |
| 22.148 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.148 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 22.148 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 22.148 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.156 | switch2 log | interface,info access-switch link up |
| 22.158 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.158 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 22.158 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.158 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.471 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 22.477 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.249 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.249 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.249 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.250 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.250 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorDesignated |
| 23.540 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.541 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.541 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.541 | access-switch log | bridge,stp uplink:0  becomes Root |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 23.541 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.541 | access-switch log | bridge,stp uplink:0  learning |
| 23.541 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.541 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 23.541 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.541 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.541 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.541 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.541 | switch2 log | bridge,stp access-switch:0  learning |
| 23.541 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.542 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.542 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 23.542 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.542 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.543 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.543 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.543 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.543 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.543 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.535 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 2 of 2, switch2:eth1 2 of 2 |
| 24.536 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 1 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 24.543 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 1 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 24.543 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 1 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 25.252 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.252 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.252 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.252 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.253 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.253 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 25.543 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.543 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.543 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.254 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 26.542 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.542 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.543 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.543 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.542 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.542 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.243 | state | Reconnect the secondary access uplink cable pass |
| 30.243 | step | Verify the single restored cable |
| 31.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.543 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.543 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.542 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.542 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.542 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.243 | step | Reconnect the primary access uplink cable |
| 34.259 | cable | access-switch:eth1 set up |
| 34.259 | cable | access-switch:eth1 up at both ends |
| 34.358 | switch1 log | interface,info access-switch link up |
| 34.360 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 34.360 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.360 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 34.360 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.361 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.361 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 34.361 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 34.361 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 34.415 | host1-to-host2 | 37 pings lost at one ping every 100 ms, traffic stopped for 3.744 to 3.952 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 37, access-switch:eth2 37 of 37, host2:eth1 0 of 37, host2:eth2 37 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37; lost replies seen at access-switch:eth1 0 of 37, access-switch:eth2 0 of 37, host2:eth1 37 of 37, host2:eth2 0 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37 |
| 34.415 | host2-to-host1 | 37 pings lost at one ping every 100 ms, traffic stopped for 3.744 to 3.952 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 37, access-switch:eth2 0 of 37, host2:eth1 37 of 37, host2:eth2 0 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37 |
| 34.423 | host1-via-switch1-to-host2 | 37 pings lost at one ping every 100 ms, traffic stopped for 3.744 to 3.952 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 13 of 37, access-switch:eth2 24 of 37, host2:eth1 0 of 37, host2:eth2 24 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37; lost replies seen at access-switch:eth1 0 of 37, access-switch:eth2 0 of 37, host2:eth1 24 of 37, host2:eth2 0 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37 |
| 34.475 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.478 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 36.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.543 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 38.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.242 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 38.242 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 38.243 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.243 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 38.243 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 38.243 | switch1 log | bridge,stp access-switch:0  learning |
| 38.243 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 38.243 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.243 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.243 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 38.243 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 38.244 | switch1 log | bridge,stp access-switch:0  forwarding |
| 38.244 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 38.244 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 38.244 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 38.244 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.542 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 41.242 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 41.242 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 42.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 52.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 54.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 56.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 58.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 60.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 62.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 64.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 66.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 68.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 70.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 72.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 74.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 76.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 78.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 80.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 82.242 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 84.252 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.252 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.252 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 84.259 | step | Verify recovery with both cables |
| 86.251 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.252 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.252 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 87.260 | state | MLAG-state sampling stopped |
| 87.260 | steps | last step ended |
| 88.215 | state | check after the steps: pass |
| 88.215 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 88.215 | state | All three switches run RSTP. pass |
| 88.215 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 88.215 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| 88.215 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 88.215 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 88.215 | streams | measurement ended; captures wait for final replies |
| 88.252 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.252 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.252 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 88.732 | stopped | captures and streams stopped |
| 88.767 | access-switch log | script,info networka access-uplink-loss end |
| 88.816 | switch1 log | script,info networka access-uplink-loss end |
| 88.859 | switch2 log | script,info networka access-uplink-loss end |
| 88.861 | switch log | marker 'networka access-uplink-loss end' written on access-switch, switch1, switch2 |
