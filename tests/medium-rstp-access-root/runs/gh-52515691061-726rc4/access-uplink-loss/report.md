# PASS — access-uplink-loss

Disconnect both access uplink cables and measure traffic recovery with RSTP after each cable returns.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208017 s | pass |
| Disconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 1 s | 1 at one ping every 100 ms | 0 to 0.209007 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208026 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 14 at one ping every 100 ms | 1.27891 to 1.38288 s | pass |
| Reconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 14 at one ping every 100 ms | 1.27986 to 1.38288 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 14 at one ping every 100 ms | 1.27986 to 1.38386 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 4 s | 14 at one ping every 100 ms | 1.28685 to 1.39186 s | pass |
| Verify the single restored cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.3958 to 2.60011 s | pass |
| Reconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 24 at one ping every 100 ms | 2.39579 to 2.59999 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 24 at one ping every 100 ms | 2.39579 to 2.59999 s | pass |
| Reconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Cable restoration · Reconnect the secondary access uplink cable

Carrier was confirmed down at 16.099 s and the up action started at 22.112 s, an interval of 6.013 s. The restoration limit starts at confirmed carrier up at 22.115 s.

| Stream | Pings sent with carrier down | Pings delivered | Initial recovery during the up step |
| --- | --- | --- | --- |
| host1:eth1 → host2:bond0 | 58 | 0 | 1.27891 to 1.38288 s |
| host2:bond0 → host1:eth1 | 58 | 0 | 1.27986 to 1.38288 s |
| host1:via-switch1 → host2:bond0 | 58 | 0 | 1.27986 to 1.38386 s |
| host1:via-switch2 → host2:bond0 | 58 | 0 | 1.28685 to 1.39186 s |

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
- host2-to-host1 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 518 frames (259 from 52:54:00:01:3a:01, 259 from 52:54:00:05:00:01), most in 10 s: 79, from 20.5725 s (Disconnect the secondary access uplink cable), most in 1 s: 32 · pass.
- switch2:eth1 · 518 frames (259 from 52:54:00:01:3a:01, 259 from 52:54:00:05:00:01), most in 10 s: 79, from 20.5725 s (Disconnect the secondary access uplink cable), most in 1 s: 32 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 88 samples, 0 unreachable, longest interval 1.00011 s.
- switch2 · 88 samples, 0 unreachable, longest interval 1.00019 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.223 | 3.777 | 205 | 144 |
| switch1 | ether2 | -0.223 | 3.777 | 23 | 23 |
| switch1 | ether3 | -0.223 | 3.777 | 122 | 46 |
| switch1 | ether4 | -0.223 | 3.777 | 51 | 118 |
| switch1 | access-switch | -0.223 | 3.777 | 122 | 46 |
| switch1 | host2 | -0.223 | 3.777 | 51 | 118 |
| switch1 | lo | -0.223 | 3.777 | 1 | 1 |
| switch1 | mgmt | -0.223 | 3.777 | 207 | 145 |
| switch2 | ether1 | -0.222 | 3.778 | 180 | 134 |
| switch2 | ether2 | -0.222 | 3.778 | 23 | 23 |
| switch2 | ether3 | -0.222 | 3.778 | 49 | 124 |
| switch2 | ether4 | -0.222 | 3.778 | 125 | 45 |
| switch2 | access-switch | -0.222 | 3.778 | 49 | 124 |
| switch2 | host2 | -0.222 | 3.778 | 125 | 45 |
| switch2 | lo | -0.222 | 3.778 | 1 | 1 |
| switch2 | mgmt | -0.222 | 3.778 | 182 | 135 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.777 | 7.778 | 36 | 31 |
| switch1 | ether2 | 3.777 | 7.778 | 15 | 15 |
| switch1 | ether3 | 3.777 | 7.778 | 119 | 46 |
| switch1 | ether4 | 3.777 | 7.778 | 45 | 119 |
| switch1 | access-switch | 3.777 | 7.778 | 119 | 46 |
| switch1 | host2 | 3.777 | 7.778 | 45 | 119 |
| switch1 | mgmt | 3.777 | 7.778 | 36 | 31 |
| switch2 | ether1 | 3.778 | 7.778 | 37 | 34 |
| switch2 | ether2 | 3.778 | 7.778 | 15 | 15 |
| switch2 | ether3 | 3.778 | 7.778 | 43 | 124 |
| switch2 | ether4 | 3.778 | 7.778 | 121 | 43 |
| switch2 | access-switch | 3.778 | 7.778 | 43 | 124 |
| switch2 | host2 | 3.778 | 7.778 | 121 | 43 |
| switch2 | mgmt | 3.778 | 7.778 | 37 | 33 |

**Disconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.778 | 15.777 | 82 | 62 |
| switch1 | ether2 | 7.778 | 15.777 | 241 | 24 |
| switch1 | ether3 | 7.778 | 15.777 | 10 | 3 |
| switch1 | ether4 | 7.778 | 15.777 | 11 | 240 |
| switch1 | access-switch | 7.778 | 15.777 | 10 | 3 |
| switch1 | host2 | 7.778 | 15.777 | 11 | 240 |
| switch1 | mgmt | 7.778 | 15.777 | 82 | 61 |
| switch2 | ether1 | 7.778 | 15.778 | 73 | 58 |
| switch2 | ether2 | 7.778 | 15.778 | 24 | 241 |
| switch2 | ether3 | 7.778 | 15.778 | 304 | 318 |
| switch2 | ether4 | 7.778 | 15.778 | 315 | 85 |
| switch2 | access-switch | 7.778 | 15.778 | 304 | 318 |
| switch2 | host2 | 7.778 | 15.778 | 315 | 85 |
| switch2 | mgmt | 7.778 | 15.778 | 73 | 58 |

**Disconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.777 | 21.777 | 52 | 48 |
| switch1 | ether2 | 15.777 | 21.777 | 78 | 14 |
| switch1 | ether4 | 15.777 | 21.777 | 5 | 70 |
| switch1 | host2 | 15.777 | 21.777 | 5 | 70 |
| switch1 | mgmt | 15.777 | 21.777 | 52 | 48 |
| switch2 | ether1 | 15.778 | 21.778 | 56 | 50 |
| switch2 | ether2 | 15.778 | 21.778 | 14 | 78 |
| switch2 | ether3 | 15.778 | 21.778 | 12 | 13 |
| switch2 | ether4 | 15.778 | 21.778 | 17 | 9 |
| switch2 | access-switch | 15.778 | 21.778 | 12 | 13 |
| switch2 | host2 | 15.778 | 21.778 | 17 | 9 |
| switch2 | mgmt | 15.778 | 21.778 | 56 | 50 |

**Reconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 21.777 | 29.777 | 77 | 56 |
| switch1 | ether2 | 21.777 | 29.777 | 232 | 41 |
| switch1 | ether4 | 21.777 | 29.777 | 7 | 205 |
| switch1 | host2 | 21.777 | 29.777 | 7 | 205 |
| switch1 | mgmt | 21.777 | 29.777 | 77 | 56 |
| switch2 | ether1 | 21.778 | 29.778 | 103 | 57 |
| switch2 | ether2 | 21.778 | 29.778 | 41 | 232 |
| switch2 | ether3 | 21.778 | 29.778 | 261 | 266 |
| switch2 | ether4 | 21.778 | 29.778 | 255 | 68 |
| switch2 | access-switch | 21.778 | 29.778 | 261 | 266 |
| switch2 | host2 | 21.778 | 29.778 | 255 | 68 |
| switch2 | mgmt | 21.778 | 29.778 | 103 | 57 |

**Verify the single restored cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 29.777 | 33.777 | 41 | 34 |
| switch1 | ether2 | 29.777 | 33.777 | 128 | 14 |
| switch1 | ether4 | 29.777 | 33.777 | 9 | 118 |
| switch1 | host2 | 29.777 | 33.777 | 9 | 118 |
| switch1 | lo | 29.777 | 33.777 | 1 | 1 |
| switch1 | mgmt | 29.777 | 33.777 | 43 | 36 |
| switch2 | ether1 | 29.778 | 33.778 | 39 | 32 |
| switch2 | ether2 | 29.778 | 33.778 | 14 | 128 |
| switch2 | ether3 | 29.778 | 33.778 | 161 | 158 |
| switch2 | ether4 | 29.778 | 33.778 | 161 | 42 |
| switch2 | access-switch | 29.778 | 33.778 | 161 | 158 |
| switch2 | host2 | 29.778 | 33.778 | 161 | 42 |
| switch2 | lo | 29.778 | 33.778 | 1 | 1 |
| switch2 | mgmt | 29.778 | 33.778 | 41 | 34 |

**Reconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.777 | 83.777 | 485 | 379 |
| switch1 | ether2 | 33.777 | 83.777 | 174 | 158 |
| switch1 | ether3 | 33.777 | 83.777 | 1459 | 509 |
| switch1 | ether4 | 33.777 | 83.777 | 508 | 1494 |
| switch1 | access-switch | 33.777 | 83.777 | 1459 | 509 |
| switch1 | host2 | 33.777 | 83.777 | 508 | 1494 |
| switch1 | lo | 33.777 | 83.777 | 1 | 1 |
| switch1 | mgmt | 33.777 | 83.777 | 486 | 379 |
| switch2 | ether1 | 33.778 | 83.778 | 469 | 387 |
| switch2 | ether2 | 33.778 | 83.778 | 158 | 174 |
| switch2 | ether3 | 33.778 | 83.778 | 554 | 1536 |
| switch2 | ether4 | 33.778 | 83.778 | 1514 | 534 |
| switch2 | access-switch | 33.778 | 83.778 | 554 | 1536 |
| switch2 | host2 | 33.778 | 83.778 | 1514 | 534 |
| switch2 | lo | 33.778 | 83.778 | 1 | 1 |
| switch2 | mgmt | 33.778 | 83.778 | 470 | 387 |

**Verify recovery with both cables**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 83.777 | 86.777 | 28 | 22 |
| switch1 | ether2 | 83.777 | 86.777 | 7 | 7 |
| switch1 | ether3 | 83.777 | 86.777 | 90 | 32 |
| switch1 | ether4 | 83.777 | 86.777 | 32 | 90 |
| switch1 | access-switch | 83.777 | 86.777 | 90 | 32 |
| switch1 | host2 | 83.777 | 86.777 | 32 | 90 |
| switch1 | mgmt | 83.777 | 86.777 | 28 | 22 |
| switch2 | ether1 | 83.778 | 86.778 | 24 | 20 |
| switch2 | ether2 | 83.778 | 86.778 | 7 | 7 |
| switch2 | ether3 | 83.778 | 86.778 | 33 | 92 |
| switch2 | ether4 | 83.778 | 86.778 | 91 | 33 |
| switch2 | access-switch | 83.778 | 86.778 | 33 | 92 |
| switch2 | host2 | 83.778 | 86.778 | 91 | 33 |
| switch2 | mgmt | 83.778 | 86.778 | 24 | 20 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.379 | test | access-uplink-loss started in lab medium-mlag-rstp-access-root |
| -0.681 | state | lab state before the test, try 1: pass |
| -0.654 | access-switch log | script,info networka access-uplink-loss start |
| -0.624 | switch1 log | script,info networka access-uplink-loss start |
| -0.577 | switch2 log | script,info networka access-uplink-loss start |
| -0.576 | switch log | marker 'networka access-uplink-loss start' written on access-switch, switch1, switch2 |
| -0.223 | state | check before the steps: pass |
| -0.223 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.223 | state | All three switches run RSTP. pass |
| -0.223 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.223 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| -0.223 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.223 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.223 | state | watching MLAG state on switch1, switch2 |
| -0.223 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.222 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.062 | capture | started at access-switch:eth1 |
| -0.062 | capture | started at access-switch:eth2 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:via-switch1 |
| -0.062 | capture | started at host1:via-switch2 |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch1:eth1 |
| -0.062 | capture | started at switch1:eth2 |
| -0.062 | capture | started at switch2:eth1 |
| -0.062 | capture | started at switch2:eth2 |
| -0.009 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.407 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.407 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.407 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.409 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.409 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.409 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.409 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.409 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.011 | quiet window | clean |
| 4.011 | step | Baseline |
| 4.411 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.411 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.411 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.412 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.412 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.413 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.413 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.413 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.413 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.413 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.012 | step | Disconnect the primary access uplink cable |
| 8.036 | cable | access-switch:eth1 set down |
| 8.036 | cable | access-switch:eth1 down at both ends |
| 8.106 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.106 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.106 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.129 | switch1 log | interface,info access-switch link down |
| 8.131 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.131 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.415 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.416 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.416 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.416 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.416 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.416 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 8.416 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.416 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 8.416 | switch1 log | bridge,stp ether2:0  becomes Root |
| 8.416 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.416 | switch1 log | bridge,stp,debug ether2:0  role transition ROOT\_AGREED |
| 8.432 | access-switch log | interface,info ether2 link down |
| 8.756 | switch1 log | interface,info ether3 link down |
| 10.416 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.416 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.416 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.417 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.417 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 12.418 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.418 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.418 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.418 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.418 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 14.420 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.420 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.420 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 16.082 | state | Disconnect the primary access uplink cable pass |
| 16.082 | step | Disconnect the secondary access uplink cable |
| 16.099 | cable | access-switch:eth2 set down |
| 16.099 | cable | access-switch:eth2 down at both ends |
| 16.114 | host2-to-host1 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.281 to 7.488 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 71 of 71, host2:eth2 0 of 71, switch1:eth1 71 of 71, switch2:eth1 71 of 71 |
| 16.115 | host1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.279 to 7.487 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71, switch1:eth1 0 of 71, switch2:eth1 0 of 71 |
| 16.115 | host1-via-switch1-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.28 to 7.489 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71, switch1:eth1 0 of 71, switch2:eth1 0 of 71 |
| 16.123 | host1-via-switch2-to-host2 | 71 pings lost at one ping every 100 ms, traffic stopped for 7.279 to 7.489 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 71, access-switch:eth2 0 of 71, host2:eth1 0 of 71, host2:eth2 0 of 71, switch1:eth1 0 of 71, switch2:eth1 0 of 71 |
| 16.162 | switch2 log | interface,info access-switch link down |
| 16.164 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 16.164 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.202 | access-switch log | interface,info uplink link down |
| 16.444 | access-switch log | interface,info ether3 link down |
| 16.861 | switch2 log | interface,info ether3 link down |
| 19.532 | switch1 log | bridge,stp ether2:0  becomes Designated |
| 19.532 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 22.099 | step | Reconnect the secondary access uplink cable |
| 22.115 | cable | access-switch:eth2 set up |
| 22.115 | cable | access-switch:eth2 up at both ends |
| 22.142 | access-switch log | interface,info uplink link up |
| 22.144 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.144 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 22.144 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 22.144 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.212 | switch2 log | interface,info access-switch link up |
| 22.214 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.214 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 22.214 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.214 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.444 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 22.872 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.426 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.427 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.427 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 23.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 23.427 | switch2 log | bridge,stp access-switch:0  learning |
| 23.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 23.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 23.427 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 23.427 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.427 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.427 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.427 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.427 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.427 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 23.427 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_LEARN |
| 23.427 | access-switch log | bridge,stp uplink:0  learning |
| 23.427 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_FORWARD |
| 23.427 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.427 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.427 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.427 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.427 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 23.427 | switch1 log | bridge,stp ether2:0  becomes Root |
| 23.427 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.427 | switch1 log | bridge,stp,debug ether2:0  role transition ROOT\_PROPOSED |
| 23.427 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.427 | switch1 log | bridge,stp,debug ether2:0  role transition ROOT\_AGREED |
| 23.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.428 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.428 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.428 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 23.578 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.579 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.579 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 24.642 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 24.642 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 24.643 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 1 of 1, switch2:eth1 1 of 1 |
| 24.650 | host1-via-switch2-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 25.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.422 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.422 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.422 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.422 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.422 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 25.582 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.582 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.582 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.582 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.582 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 26.423 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 27.424 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.425 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.425 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 29.427 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.427 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.427 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.427 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.427 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 30.248 | state | Reconnect the secondary access uplink cable pass |
| 30.248 | step | Verify the single restored cable |
| 31.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.419 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.419 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 33.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.421 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.421 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.422 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.422 | switch1 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 34.248 | step | Reconnect the primary access uplink cable |
| 34.264 | cable | access-switch:eth1 set up |
| 34.264 | cable | access-switch:eth1 up at both ends |
| 34.309 | switch1 log | interface,info access-switch link up |
| 34.312 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 34.312 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.312 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 34.312 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.407 | host2-to-host1 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.396 to 2.6 s, request absent at destination; lost requests seen at access-switch:eth1 13 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 34.407 | host1-via-switch1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.396 to 2.6 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 24, access-switch:eth2 24 of 24, host2:eth1 0 of 24, host2:eth2 24 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at access-switch:eth1 13 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 34.407 | host1-to-host2 | 24 pings lost at one ping every 100 ms, traffic stopped for 2.396 to 2.6 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 24, access-switch:eth2 24 of 24, host2:eth1 0 of 24, host2:eth2 24 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24; lost replies seen at access-switch:eth1 13 of 24, access-switch:eth2 0 of 24, host2:eth1 24 of 24, host2:eth2 0 of 24, switch1:eth1 0 of 24, switch2:eth1 0 of 24 |
| 34.452 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 34.774 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 35.425 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.425 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.425 | switch1 log | bridge,stp ether2:0  becomes Alternate |
| 35.425 | switch1 log | bridge,stp access-switch:0  becomes Root |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 35.425 | switch1 log | bridge,stp access-switch:0  learning |
| 35.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 35.425 | switch1 log | bridge,stp,debug ether2:0  role transition ALTERNATE\_PORT |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 35.425 | switch1 log | bridge,stp access-switch:0  forwarding |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 35.425 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 35.425 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.426 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 35.426 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 35.568 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.420 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.572 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 37.572 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.572 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 37.582 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 38.562 | switch1 log | bridge,stp ether2:0  becomes Designated |
| 38.562 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 38.562 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 38.562 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 38.562 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.562 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.562 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 38.563 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 38.563 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 39.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.424 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.424 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.564 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.565 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.565 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 40.592 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 41.427 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.427 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.427 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.427 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.427 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.568 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 41.568 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 41.568 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.568 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8401 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.568 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 43.430 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.431 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.431 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.432 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.432 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.434 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.435 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.435 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.438 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.438 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.438 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.438 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.440 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.441 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.441 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.441 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.442 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.443 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.444 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.445 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.445 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.445 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.445 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.447 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.447 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.447 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.447 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.448 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.449 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.449 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.449 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.449 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.450 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.451 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.451 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.451 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.451 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.452 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.453 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.453 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.453 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.453 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.455 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.455 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.457 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.457 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.457 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.457 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.457 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.459 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.459 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.459 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.459 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.461 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.461 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.461 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.461 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.462 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.463 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.463 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.463 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.463 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.465 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.465 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.465 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.465 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.465 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.467 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.467 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.467 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.467 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.468 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.468 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.469 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.470 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.470 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.470 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.470 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.264 | step | Verify recovery with both cables |
| 85.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.472 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.472 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.472 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.264 | state | MLAG-state sampling stopped |
| 87.265 | steps | last step ended |
| 87.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.473 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.473 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.473 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.212 | state | check after the steps: pass |
| 88.212 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 88.212 | state | All three switches run RSTP. pass |
| 88.212 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 88.212 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| 88.212 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 88.212 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 88.212 | streams | measurement ended; captures wait for final replies |
| 88.726 | stopped | captures and streams stopped |
| 88.752 | access-switch log | script,info networka access-uplink-loss end |
| 88.790 | switch1 log | script,info networka access-uplink-loss end |
| 88.837 | switch2 log | script,info networka access-uplink-loss end |
| 88.841 | switch log | marker 'networka access-uplink-loss end' written on access-switch, switch1, switch2 |
