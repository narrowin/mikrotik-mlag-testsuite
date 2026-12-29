# ERROR — access-uplink-loss

Disconnect both access uplink cables and measure traffic recovery with RSTP after each cable returns.

- Step Reconnect the primary access uplink cable is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.207671 s | pass |
| Disconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 1 s | 1 at one ping every 100 ms | 0 to 0.206922 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 1 s | 1 at one ping every 100 ms | 0 to 0.208653 s | pass |
| Disconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Disconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the secondary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 21 at one ping every 100 ms | 1.76844 to 1.87246 s | pass |
| Reconnect the secondary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 20 at one ping every 100 ms | 1.7854 to 1.88844 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 20 at one ping every 100 ms | 1.78442 to 1.88844 s | pass |
| Reconnect the secondary access uplink cable | host1:via-switch2 → host2:bond0 | 4 s | 20 at one ping every 100 ms | 1.78442 to 1.88844 s | pass |
| Verify the single restored cable | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the single restored cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reconnect the primary access uplink cable | host1:eth1 → host2:bond0 | 4 s | 37 at one ping every 100 ms | 3.74406 to 3.95201 s | pass |
| Reconnect the primary access uplink cable | host2:bond0 → host1:eth1 | 4 s | 38 at one ping every 100 ms | 3.84801 to 4.055 s | error |
| Reconnect the primary access uplink cable | host1:via-switch1 → host2:bond0 | 4 s | 38 at one ping every 100 ms | 3.84801 to 4.05501 s | error |
| Reconnect the primary access uplink cable | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify recovery with both cables | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Cable restoration · Reconnect the secondary access uplink cable

Carrier was confirmed down at 16.117 s and the up action started at 22.131 s, an interval of 6.014 s. The restoration limit starts at confirmed carrier up at 22.134 s.

| Stream | Pings sent with carrier down | Pings delivered | Initial recovery during the up step |
| --- | --- | --- | --- |
| host1:eth1 → host2:bond0 | 57 | 0 | 1.76844 to 1.87246 s |
| host2:bond0 → host1:eth1 | 58 | 0 | 1.7854 to 1.88844 s |
| host1:via-switch1 → host2:bond0 | 58 | 0 | 1.78442 to 1.88844 s |
| host1:via-switch2 → host2:bond0 | 58 | 0 | 1.78442 to 1.88844 s |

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
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 460 frames (230 from 52:54:00:c1:26:01, 230 from 52:54:00:e7:6f:01), most in 10 s: 72, from 16.1601 s (Disconnect the secondary access uplink cable), most in 1 s: 26 · pass.
- switch2:eth1 · 460 frames (230 from 52:54:00:c1:26:01, 230 from 52:54:00:e7:6f:01), most in 10 s: 72, from 16.16 s (Disconnect the secondary access uplink cable), most in 1 s: 26 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 88 samples, 0 unreachable, longest interval 1.00036 s.
- switch2 · 88 samples, 0 unreachable, longest interval 1.00118 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.173 | 3.827 | 200 | 144 |
| switch1 | ether2 | -0.173 | 3.827 | 27 | 26 |
| switch1 | ether3 | -0.173 | 3.827 | 125 | 50 |
| switch1 | ether4 | -0.173 | 3.827 | 54 | 120 |
| switch1 | access-switch | -0.173 | 3.827 | 125 | 50 |
| switch1 | host2 | -0.173 | 3.827 | 54 | 120 |
| switch1 | lo | -0.173 | 3.827 | 1 | 1 |
| switch1 | mgmt | -0.173 | 3.827 | 202 | 145 |
| switch2 | ether1 | -0.173 | 3.827 | 193 | 139 |
| switch2 | ether2 | -0.173 | 3.827 | 29 | 30 |
| switch2 | ether3 | -0.173 | 3.827 | 49 | 125 |
| switch2 | ether4 | -0.173 | 3.827 | 130 | 46 |
| switch2 | access-switch | -0.173 | 3.827 | 49 | 125 |
| switch2 | host2 | -0.173 | 3.827 | 130 | 46 |
| switch2 | lo | -0.173 | 3.827 | 1 | 1 |
| switch2 | mgmt | -0.173 | 3.827 | 195 | 140 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.827 | 7.827 | 27 | 23 |
| switch1 | ether2 | 3.827 | 7.827 | 7 | 6 |
| switch1 | ether3 | 3.827 | 7.827 | 94 | 33 |
| switch1 | ether4 | 3.827 | 7.827 | 33 | 92 |
| switch1 | access-switch | 3.827 | 7.827 | 94 | 33 |
| switch1 | host2 | 3.827 | 7.827 | 33 | 92 |
| switch1 | mgmt | 3.827 | 7.827 | 27 | 23 |
| switch2 | ether1 | 3.827 | 7.827 | 32 | 28 |
| switch2 | ether2 | 3.827 | 7.827 | 10 | 9 |
| switch2 | ether3 | 3.827 | 7.827 | 45 | 125 |
| switch2 | ether4 | 3.827 | 7.827 | 124 | 45 |
| switch2 | access-switch | 3.827 | 7.827 | 45 | 125 |
| switch2 | host2 | 3.827 | 7.827 | 124 | 45 |
| switch2 | mgmt | 3.827 | 7.827 | 32 | 28 |

**Disconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.827 | 15.827 | 72 | 63 |
| switch1 | ether2 | 7.827 | 15.827 | 242 | 23 |
| switch1 | ether3 | 7.827 | 15.827 | 37 | 13 |
| switch1 | ether4 | 7.827 | 15.827 | 20 | 269 |
| switch1 | access-switch | 7.827 | 15.827 | 37 | 13 |
| switch1 | host2 | 7.827 | 15.827 | 20 | 269 |
| switch1 | mgmt | 7.827 | 15.827 | 71 | 62 |
| switch2 | ether1 | 7.827 | 15.827 | 71 | 61 |
| switch2 | ether2 | 7.827 | 15.827 | 19 | 240 |
| switch2 | ether3 | 7.827 | 15.827 | 310 | 313 |
| switch2 | ether4 | 7.827 | 15.827 | 314 | 84 |
| switch2 | access-switch | 7.827 | 15.827 | 310 | 313 |
| switch2 | host2 | 7.827 | 15.827 | 314 | 84 |
| switch2 | mgmt | 7.827 | 15.827 | 71 | 60 |

**Disconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 15.827 | 21.827 | 41 | 38 |
| switch1 | ether2 | 15.827 | 21.827 | 66 | 12 |
| switch1 | ether4 | 15.827 | 21.827 | 4 | 59 |
| switch1 | host2 | 15.827 | 21.827 | 5 | 69 |
| switch1 | mgmt | 15.827 | 21.827 | 49 | 45 |
| switch2 | ether1 | 15.827 | 21.827 | 48 | 44 |
| switch2 | ether2 | 15.827 | 21.827 | 16 | 79 |
| switch2 | ether3 | 15.827 | 21.827 | 11 | 9 |
| switch2 | ether4 | 15.827 | 21.827 | 14 | 8 |
| switch2 | access-switch | 15.827 | 21.827 | 11 | 9 |
| switch2 | host2 | 15.827 | 21.827 | 14 | 8 |
| switch2 | mgmt | 15.827 | 21.827 | 47 | 43 |

**Reconnect the secondary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 21.827 | 29.827 | 71 | 62 |
| switch1 | ether2 | 21.827 | 29.827 | 197 | 33 |
| switch1 | ether4 | 21.827 | 29.827 | 7 | 175 |
| switch1 | host2 | 21.827 | 29.827 | 7 | 193 |
| switch1 | mgmt | 21.827 | 29.827 | 73 | 60 |
| switch2 | ether1 | 21.827 | 29.827 | 93 | 58 |
| switch2 | ether2 | 21.827 | 29.827 | 31 | 213 |
| switch2 | ether3 | 21.827 | 29.827 | 236 | 238 |
| switch2 | ether4 | 21.827 | 29.827 | 227 | 63 |
| switch2 | access-switch | 21.827 | 29.827 | 236 | 238 |
| switch2 | host2 | 21.827 | 29.827 | 227 | 63 |
| switch2 | mgmt | 21.827 | 29.827 | 93 | 58 |

**Verify the single restored cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 29.827 | 33.827 | 37 | 28 |
| switch1 | ether2 | 29.827 | 33.827 | 128 | 18 |
| switch1 | ether4 | 29.827 | 33.827 | 9 | 118 |
| switch1 | host2 | 29.827 | 33.827 | 8 | 90 |
| switch1 | lo | 29.827 | 33.827 | 1 | 1 |
| switch1 | mgmt | 29.827 | 33.827 | 28 | 23 |
| switch2 | ether1 | 29.827 | 33.827 | 36 | 28 |
| switch2 | ether2 | 29.827 | 33.827 | 18 | 131 |
| switch2 | ether3 | 29.827 | 33.827 | 168 | 167 |
| switch2 | ether4 | 29.827 | 33.827 | 170 | 44 |
| switch2 | access-switch | 29.827 | 33.827 | 168 | 167 |
| switch2 | host2 | 29.827 | 33.827 | 170 | 44 |
| switch2 | lo | 29.827 | 33.827 | 1 | 1 |
| switch2 | mgmt | 29.827 | 33.827 | 38 | 30 |

**Reconnect the primary access uplink cable**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 33.827 | 83.827 | 456 | 372 |
| switch1 | ether2 | 33.827 | 83.827 | 178 | 135 |
| switch1 | ether3 | 33.827 | 83.827 | 1369 | 499 |
| switch1 | ether4 | 33.827 | 83.827 | 488 | 1483 |
| switch1 | access-switch | 33.827 | 83.827 | 1369 | 499 |
| switch1 | host2 | 33.827 | 83.827 | 488 | 1483 |
| switch1 | lo | 33.827 | 83.827 | 1 | 1 |
| switch1 | mgmt | 33.827 | 83.827 | 456 | 372 |
| switch2 | ether1 | 33.827 | 83.827 | 417 | 364 |
| switch2 | ether2 | 33.827 | 83.827 | 135 | 148 |
| switch2 | ether3 | 33.827 | 83.827 | 550 | 1493 |
| switch2 | ether4 | 33.827 | 83.827 | 1497 | 534 |
| switch2 | access-switch | 33.827 | 83.827 | 550 | 1493 |
| switch2 | host2 | 33.827 | 83.827 | 1497 | 534 |
| switch2 | lo | 33.827 | 83.827 | 1 | 1 |
| switch2 | mgmt | 33.827 | 83.827 | 419 | 365 |

**Verify recovery with both cables**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 83.827 | 86.827 | 24 | 22 |
| switch1 | ether2 | 83.827 | 86.827 | 6 | 6 |
| switch1 | ether3 | 83.827 | 86.827 | 91 | 32 |
| switch1 | ether4 | 83.827 | 86.827 | 31 | 90 |
| switch1 | access-switch | 83.827 | 86.827 | 91 | 32 |
| switch1 | host2 | 83.827 | 86.827 | 31 | 90 |
| switch1 | mgmt | 83.827 | 86.827 | 24 | 22 |
| switch2 | ether1 | 83.827 | 86.827 | 24 | 20 |
| switch2 | ether2 | 83.827 | 86.827 | 9 | 9 |
| switch2 | ether3 | 83.827 | 86.827 | 31 | 88 |
| switch2 | ether4 | 83.827 | 86.827 | 87 | 30 |
| switch2 | access-switch | 83.827 | 86.827 | 31 | 88 |
| switch2 | host2 | 83.827 | 86.827 | 87 | 30 |
| switch2 | mgmt | 83.827 | 86.827 | 24 | 20 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.287 | test | access-uplink-loss started in lab medium-mlag-rstp |
| -0.600 | state | lab state before the test, try 1: pass |
| -0.569 | access-switch log | script,info networka access-uplink-loss start |
| -0.548 | switch1 log | script,info networka access-uplink-loss start |
| -0.515 | switch2 log | script,info networka access-uplink-loss start |
| -0.513 | switch log | marker 'networka access-uplink-loss start' written on access-switch, switch1, switch2 |
| -0.174 | state | check before the steps: pass |
| -0.174 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.174 | state | All three switches run RSTP. pass |
| -0.174 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.174 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| -0.174 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.174 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.174 | state | watching MLAG state on switch1, switch2 |
| -0.173 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.173 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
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
| -0.004 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.019 | quiet window | clean |
| 4.019 | step | Baseline |
| 4.231 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.230 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.231 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.231 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.020 | step | Disconnect the primary access uplink cable |
| 8.053 | cable | access-switch:eth1 set down |
| 8.054 | cable | access-switch:eth1 down at both ends |
| 8.100 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.107 | host1-via-switch1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 1 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1; lost replies seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.108 | host2-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 1, access-switch:eth2 0 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch1:eth1 0 of 1, switch2:eth1 0 of 1 |
| 8.127 | switch1 log | interface,info access-switch link down |
| 8.602 | switch1 log | interface,info ether3 link down |
| 8.711 | access-switch log | interface,info ether2 link down |
| 8.940 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.940 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.940 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.940 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.940 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.940 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 11.940 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.940 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.940 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 13.941 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.941 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.941 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.940 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.941 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.941 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.099 | state | Disconnect the primary access uplink cable pass |
| 16.099 | step | Disconnect the secondary access uplink cable |
| 16.117 | cable | access-switch:eth2 set down |
| 16.117 | cable | access-switch:eth2 down at both ends |
| 16.119 | host1-via-switch2-to-host2 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.008 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 76, access-switch:eth2 0 of 76, host2:eth1 0 of 76, host2:eth2 0 of 76, switch1:eth1 0 of 76, switch2:eth1 0 of 76 |
| 16.119 | host1-via-switch1-to-host2 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.8 to 8.008 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 76, access-switch:eth2 0 of 76, host2:eth1 0 of 76, host2:eth2 0 of 76, switch1:eth1 0 of 76, switch2:eth1 0 of 76 |
| 16.119 | host2-to-host1 | 76 pings lost at one ping every 100 ms, traffic stopped for 7.801 to 8.007 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 76, access-switch:eth2 0 of 76, host2:eth1 76 of 76, host2:eth2 0 of 76, switch1:eth1 76 of 76, switch2:eth1 76 of 76 |
| 16.150 | access-switch log | interface,info uplink link down |
| 16.153 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 16.160 | switch2 log | interface,info access-switch link down |
| 16.207 | host1-to-host2 | 75 pings lost at one ping every 100 ms, traffic stopped for 7.696 to 7.907 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 75, access-switch:eth2 0 of 75, host2:eth1 0 of 75, host2:eth2 0 of 75, switch1:eth1 0 of 75, switch2:eth1 0 of 75 |
| 16.269 | switch2 log | interface,info ether3 link down |
| 16.713 | access-switch log | interface,info ether3 link down |
| 22.117 | step | Reconnect the secondary access uplink cable |
| 22.134 | cable | access-switch:eth2 set up |
| 22.134 | cable | access-switch:eth2 up at both ends |
| 22.201 | access-switch log | interface,info uplink link up |
| 22.203 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 22.203 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 22.203 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 22.203 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.208 | switch2 log | interface,info access-switch link up |
| 22.210 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 22.210 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 22.210 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 22.210 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.281 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 22.716 | access-switch log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.378 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.378 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorDesignated |
| 23.953 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.954 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.954 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.954 | access-switch log | bridge,stp uplink:0  becomes Root |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 23.954 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 23.954 | access-switch log | bridge,stp uplink:0  learning |
| 23.954 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 23.954 | access-switch log | bridge,stp uplink:0  forwarding |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 23.954 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 23.954 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.954 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.954 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 23.954 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 23.954 | switch2 log | bridge,stp access-switch:0  learning |
| 23.954 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 23.955 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.955 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 23.955 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.955 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.955 | switch2 log | bridge,stp access-switch:0  forwarding |
| 23.955 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.955 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.955 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.955 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.527 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 3, access-switch:eth2 1 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 24.543 | host1-via-switch2-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 24.543 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 1 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 2 of 2, switch2:eth1 2 of 2 |
| 24.543 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 25.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 25.379 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.379 | switch1 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 40000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.379 | switch1 log | bridge,stp,debug ether2:0  rcv info InferiorRootAlternate |
| 25.950 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.951 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.951 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.381 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 26.950 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.950 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 27.951 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.951 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.951 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.950 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.950 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.950 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.255 | state | Reconnect the secondary access uplink cable pass |
| 30.255 | step | Verify the single restored cable |
| 31.950 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.950 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.950 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.950 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.950 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.950 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.255 | step | Reconnect the primary access uplink cable |
| 34.272 | cable | access-switch:eth1 set up |
| 34.272 | cable | access-switch:eth1 up at both ends |
| 34.307 | switch1 log | interface,info access-switch link up |
| 34.309 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 34.309 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 34.309 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 34.309 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.309 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.309 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 34.319 | host2-to-host1 | 38 pings lost at one ping every 100 ms, traffic stopped for 3.848 to 4.055 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 38, access-switch:eth2 0 of 38, host2:eth1 38 of 38, host2:eth2 0 of 38, switch1:eth1 0 of 38, switch2:eth1 0 of 38 |
| 34.319 | host1-via-switch1-to-host2 | 38 pings lost at one ping every 100 ms, traffic stopped for 3.848 to 4.055 s, reply absent at source, request absent at destination; lost requests seen at access-switch:eth1 12 of 38, access-switch:eth2 26 of 38, host2:eth1 0 of 38, host2:eth2 26 of 38, switch1:eth1 0 of 38, switch2:eth1 0 of 38; lost replies seen at access-switch:eth1 0 of 38, access-switch:eth2 0 of 38, host2:eth1 26 of 38, host2:eth2 0 of 38, switch1:eth1 0 of 38, switch2:eth1 0 of 38 |
| 34.407 | host1-to-host2 | 37 pings lost at one ping every 100 ms, traffic stopped for 3.744 to 3.952 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 37, access-switch:eth2 37 of 37, host2:eth1 0 of 37, host2:eth2 37 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37; lost replies seen at access-switch:eth1 0 of 37, access-switch:eth2 0 of 37, host2:eth1 37 of 37, host2:eth2 0 of 37, switch1:eth1 0 of 37, switch2:eth1 0 of 37 |
| 34.630 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 34.721 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 36.240 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.242 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 38.242 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 38.242 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 38.242 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 38.242 | switch1 log | bridge,stp access-switch:0  learning |
| 38.242 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 38.242 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.242 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.242 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 38.242 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 38.243 | switch1 log | bridge,stp access-switch:0  forwarding |
| 38.243 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 38.243 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 38.243 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 38.243 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.950 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 41.241 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 41.241 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 42.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 52.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 54.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 56.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 56.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 58.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 58.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 60.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 60.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 62.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 62.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 64.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 64.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 66.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 66.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 68.246 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.246 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 68.246 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 70.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 70.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 72.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 72.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 74.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 74.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 76.244 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.245 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 76.245 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 78.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 78.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 80.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 80.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 82.241 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.241 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 82.241 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 84.251 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.251 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 84.251 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 84.272 | step | Verify recovery with both cables |
| 86.251 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.251 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 86.251 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 87.273 | state | MLAG-state sampling stopped |
| 87.273 | steps | last step ended |
| 88.220 | state | check after the steps: pass |
| 88.220 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 88.220 | state | All three switches run RSTP. pass |
| 88.220 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 88.220 | state | Every bridge port forwards, the access uplink has its RSTP roles, and the host ports are edge ports. pass |
| 88.220 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 88.220 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 88.220 | streams | measurement ended; captures wait for final replies |
| 88.255 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.255 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8401 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 88.255 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 88.737 | stopped | captures and streams stopped |
| 88.759 | access-switch log | script,info networka access-uplink-loss end |
| 88.789 | switch1 log | script,info networka access-uplink-loss end |
| 88.816 | switch2 log | script,info networka access-uplink-loss end |
| 88.831 | switch log | marker 'networka access-uplink-loss end' written on access-switch, switch1, switch2 |
