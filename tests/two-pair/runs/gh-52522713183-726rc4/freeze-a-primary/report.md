# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.028 s with carrier on all 3 data cables.
- The TAP interfaces counted 1 packets toward the paused guest and zero from it. They counted 761 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 61 s before the pause and 70 s after resume.
- All lab state checks passed 8.628 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 196 at one ping every 100 ms | 20.279 to 20.488 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 196 at one ping every 100 ms | 20.2782 to 20.4879 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 196 at one ping every 100 ms | 20.279 to 20.488 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 196 at one ping every 100 ms | 20.2782 to 20.4879 s | fail |
| Resume the same guest | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the original paths | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the original paths | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Verify the original paths | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Baseline state** · pass
- All four bridges have the selected MLAG LACP fallback setting. · pass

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
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## Path check · Verify the original paths

**pass**
- host1-to-host2 requests at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at host1:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 288 frames (126 from 52:54:00:10:9e:01, 162 from 52:54:00:e5:d1:01), most in 10 s: 113, from 28.2583 s (Pause the MLAG primary of pair A), most in 1 s: 54 · pass.
- switch-a2:eth1 · 288 frames (126 from 52:54:00:10:9e:01, 162 from 52:54:00:e5:d1:01), most in 10 s: 113, from 28.2583 s (Pause the MLAG primary of pair A), most in 1 s: 54 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 288 frames (144 from 52:54:00:39:2b:01, 144 from 52:54:00:fe:77:01), most in 10 s: 60, from 19.3784 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.
- switch-b2:eth1 · 288 frames (144 from 52:54:00:39:2b:01, 144 from 52:54:00:fe:77:01), most in 10 s: 60, from 19.3784 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500212 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.5003 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500631 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.298 | 3.702 | 192 | 157 |
| switch-a2 | ether2 | -0.298 | 3.702 | 30 | 34 |
| switch-a2 | ether3 | -0.298 | 3.702 | 48 | 54 |
| switch-a2 | ether4 | -0.298 | 3.702 | 53 | 46 |
| switch-a2 | host2 | -0.298 | 3.702 | 53 | 46 |
| switch-a2 | inter-pair | -0.298 | 3.702 | 48 | 54 |
| switch-a2 | lo | -0.298 | 3.702 | 1 | 1 |
| switch-a2 | mgmt | -0.298 | 3.702 | 194 | 154 |
| switch-b1 | ether1 | -0.297 | 3.703 | 199 | 161 |
| switch-b1 | ether2 | -0.297 | 3.703 | 46 | 31 |
| switch-b1 | ether3 | -0.297 | 3.703 | 98 | 93 |
| switch-b1 | ether4 | -0.297 | 3.703 | 93 | 96 |
| switch-b1 | host1 | -0.297 | 3.703 | 93 | 96 |
| switch-b1 | inter-pair | -0.297 | 3.703 | 98 | 93 |
| switch-b1 | lo | -0.297 | 3.703 | 1 | 1 |
| switch-b1 | mgmt | -0.297 | 3.703 | 201 | 156 |
| switch-b2 | ether1 | -0.297 | 3.703 | 203 | 160 |
| switch-b2 | ether2 | -0.297 | 3.703 | 31 | 42 |
| switch-b2 | ether3 | -0.297 | 3.703 | 54 | 49 |
| switch-b2 | ether4 | -0.297 | 3.703 | 53 | 47 |
| switch-b2 | host1 | -0.297 | 3.703 | 53 | 47 |
| switch-b2 | inter-pair | -0.297 | 3.703 | 54 | 49 |
| switch-b2 | lo | -0.297 | 3.703 | 1 | 1 |
| switch-b2 | mgmt | -0.297 | 3.703 | 205 | 158 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.702 | 7.702 | 59 | 58 |
| switch-a2 | ether2 | 3.702 | 7.702 | 10 | 13 |
| switch-a2 | ether3 | 3.702 | 7.702 | 43 | 42 |
| switch-a2 | ether4 | 3.702 | 7.702 | 43 | 43 |
| switch-a2 | host2 | 3.702 | 7.702 | 43 | 43 |
| switch-a2 | inter-pair | 3.702 | 7.702 | 43 | 42 |
| switch-a2 | mgmt | 3.702 | 7.702 | 59 | 58 |
| switch-b1 | ether1 | 3.703 | 7.703 | 60 | 56 |
| switch-b1 | ether2 | 3.703 | 7.703 | 13 | 10 |
| switch-b1 | ether3 | 3.703 | 7.703 | 83 | 83 |
| switch-b1 | ether4 | 3.703 | 7.703 | 83 | 84 |
| switch-b1 | host1 | 3.703 | 7.703 | 83 | 84 |
| switch-b1 | inter-pair | 3.703 | 7.703 | 83 | 83 |
| switch-b1 | mgmt | 3.703 | 7.703 | 60 | 56 |
| switch-b2 | ether1 | 3.703 | 7.703 | 62 | 57 |
| switch-b2 | ether2 | 3.703 | 7.703 | 10 | 13 |
| switch-b2 | ether3 | 3.703 | 7.703 | 42 | 43 |
| switch-b2 | ether4 | 3.703 | 7.703 | 43 | 43 |
| switch-b2 | host1 | 3.703 | 7.703 | 43 | 43 |
| switch-b2 | inter-pair | 3.703 | 7.703 | 42 | 43 |
| switch-b2 | mgmt | 3.703 | 7.703 | 62 | 57 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.702 | 28.202 | 309 | 270 |
| switch-a2 | ether2 | 7.702 | 28.202 | 42 | 2 |
| switch-a2 | ether3 | 7.702 | 28.202 | 367 | 215 |
| switch-a2 | ether4 | 7.702 | 28.202 | 214 | 368 |
| switch-a2 | bridge | 7.702 | 28.202 | 4 | 0 |
| switch-a2 | host2 | 7.702 | 28.202 | 214 | 368 |
| switch-a2 | inter-pair | 7.702 | 28.202 | 367 | 215 |
| switch-a2 | mgmt | 7.702 | 28.202 | 309 | 270 |
| switch-b1 | ether1 | 7.703 | 28.203 | 323 | 282 |
| switch-b1 | ether2 | 7.703 | 28.203 | 50 | 53 |
| switch-b1 | ether3 | 7.703 | 28.203 | 308 | 14 |
| switch-b1 | ether4 | 7.703 | 28.203 | 32 | 376 |
| switch-b1 | host1 | 7.703 | 28.203 | 32 | 376 |
| switch-b1 | inter-pair | 7.703 | 28.203 | 308 | 14 |
| switch-b1 | mgmt | 7.703 | 28.203 | 323 | 282 |
| switch-b2 | ether1 | 7.703 | 28.203 | 321 | 282 |
| switch-b2 | ether2 | 7.703 | 28.203 | 53 | 50 |
| switch-b2 | ether3 | 7.703 | 28.203 | 215 | 367 |
| switch-b2 | ether4 | 7.703 | 28.203 | 372 | 211 |
| switch-b2 | host1 | 7.703 | 28.203 | 372 | 211 |
| switch-b2 | inter-pair | 7.703 | 28.203 | 215 | 367 |
| switch-b2 | lo | 7.703 | 28.203 | 1 | 1 |
| switch-b2 | mgmt | 7.703 | 28.203 | 323 | 283 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.202 | 53.202 | 470 | 399 |
| switch-a2 | ether2 | 28.202 | 53.202 | 97 | 98 |
| switch-a2 | ether3 | 28.202 | 53.202 | 281 | 264 |
| switch-a2 | ether4 | 28.202 | 53.202 | 272 | 276 |
| switch-a2 | bridge | 28.202 | 53.202 | 2 | 0 |
| switch-a2 | host2 | 28.202 | 53.202 | 272 | 276 |
| switch-a2 | inter-pair | 28.202 | 53.202 | 281 | 264 |
| switch-a2 | lo | 28.202 | 53.202 | 1 | 1 |
| switch-a2 | mgmt | 28.202 | 53.202 | 471 | 400 |
| switch-b1 | ether1 | 28.203 | 53.203 | 482 | 402 |
| switch-b1 | ether2 | 28.203 | 53.203 | 72 | 69 |
| switch-b1 | ether3 | 28.203 | 53.203 | 535 | 514 |
| switch-b1 | ether4 | 28.203 | 53.203 | 519 | 533 |
| switch-b1 | host1 | 28.203 | 53.203 | 519 | 533 |
| switch-b1 | inter-pair | 28.203 | 53.203 | 535 | 514 |
| switch-b1 | lo | 28.203 | 53.203 | 1 | 1 |
| switch-b1 | mgmt | 28.203 | 53.203 | 484 | 404 |
| switch-b2 | ether1 | 28.203 | 53.203 | 473 | 418 |
| switch-b2 | ether2 | 28.203 | 53.203 | 69 | 72 |
| switch-b2 | ether3 | 28.203 | 53.203 | 264 | 281 |
| switch-b2 | ether4 | 28.203 | 53.203 | 280 | 265 |
| switch-b2 | host1 | 28.203 | 53.203 | 280 | 265 |
| switch-b2 | inter-pair | 28.203 | 53.203 | 264 | 281 |
| switch-b2 | mgmt | 28.203 | 53.203 | 473 | 418 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.202 | 57.202 | 65 | 56 |
| switch-a2 | ether2 | 53.202 | 57.202 | 10 | 12 |
| switch-a2 | ether3 | 53.202 | 57.202 | 41 | 42 |
| switch-a2 | ether4 | 53.202 | 57.202 | 41 | 42 |
| switch-a2 | host2 | 53.202 | 57.202 | 41 | 42 |
| switch-a2 | inter-pair | 53.202 | 57.202 | 41 | 42 |
| switch-a2 | mgmt | 53.202 | 57.202 | 65 | 55 |
| switch-b1 | ether1 | 53.203 | 57.203 | 67 | 57 |
| switch-b1 | ether2 | 53.203 | 57.203 | 10 | 8 |
| switch-b1 | ether3 | 53.203 | 57.203 | 83 | 83 |
| switch-b1 | ether4 | 53.203 | 57.203 | 82 | 83 |
| switch-b1 | host1 | 53.203 | 57.203 | 82 | 83 |
| switch-b1 | inter-pair | 53.203 | 57.203 | 83 | 83 |
| switch-b1 | mgmt | 53.203 | 57.203 | 67 | 57 |
| switch-b2 | ether1 | 53.203 | 57.203 | 66 | 57 |
| switch-b2 | ether2 | 53.203 | 57.203 | 8 | 10 |
| switch-b2 | ether3 | 53.203 | 57.203 | 42 | 41 |
| switch-b2 | ether4 | 53.203 | 57.203 | 41 | 42 |
| switch-b2 | host1 | 53.203 | 57.203 | 41 | 42 |
| switch-b2 | inter-pair | 53.203 | 57.203 | 42 | 41 |
| switch-b2 | mgmt | 53.203 | 57.203 | 66 | 57 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 288 samples, 0 unreachable, longest interval 0.200938 s.
- host2 · 288 samples, 0 unreachable, longest interval 0.200285 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.096 | 3.907 | 82 | 82 |
| host1 | eth2 | -0.096 | 3.907 | 43 | 46 |
| host2 | eth1 | -0.096 | 3.906 | 82 | 81 |
| host2 | eth2 | -0.096 | 3.906 | 43 | 47 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.907 | 7.909 | 82 | 80 |
| host1 | eth2 | 3.907 | 7.909 | 42 | 41 |
| host2 | eth1 | 3.906 | 7.908 | 81 | 82 |
| host2 | eth2 | 3.906 | 7.908 | 42 | 42 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.909 | 28.518 | 418 | 63 |
| host1 | eth2 | 7.909 | 28.518 | 218 | 389 |
| host2 | eth1 | 7.908 | 28.518 | 46 | 346 |
| host2 | eth2 | 7.908 | 28.518 | 383 | 223 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.518 | 53.129 | 498 | 494 |
| host1 | eth2 | 28.518 | 53.129 | 261 | 265 |
| host2 | eth1 | 28.518 | 53.129 | 492 | 499 |
| host2 | eth2 | 28.518 | 53.129 | 264 | 265 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.129 | 57.131 | 80 | 81 |
| host1 | eth2 | 53.129 | 57.131 | 42 | 48 |
| host2 | eth1 | 53.129 | 57.131 | 82 | 82 |
| host2 | eth2 | 53.129 | 57.131 | 42 | 47 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.663207 to 58.6966 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.507 | test | freeze-a-primary started in lab two-pair |
| -0.723 | state | lab state before the test, try 1: pass |
| -0.692 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.663 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.637 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.610 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.607 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.299 | state | check before the steps: pass |
| -0.299 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.299 | state | All four switches run with spanning tree off. pass |
| -0.299 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.299 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.299 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.299 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.299 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.298 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.298 | state | watching host bonds on host1, host2 |
| -0.298 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.297 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.297 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.296 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:10:9e:03 |
| -0.296 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:10:9e:03 |
| -0.296 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:39:2b:03 |
| -0.296 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:39:2b:03 |
| -0.117 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:eth1 |
| -0.116 | capture | started at host2:eth2 |
| -0.116 | capture | started at switch-a1:eth1 |
| -0.116 | capture | started at switch-a2:eth1 |
| -0.116 | capture | started at switch-a2:eth2 |
| -0.116 | capture | started at switch-b2:eth1 |
| -0.066 | capture | started at host1:bond0 |
| -0.065 | capture | started at host1:eth1 |
| -0.065 | capture | started at host1:eth2 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at switch-a1:eth2 |
| -0.065 | capture | started at switch-b1:eth1 |
| -0.065 | capture | started at switch-b1:eth2 |
| -0.065 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.018 | quiet window | clean |
| 4.018 | step | Baseline |
| 8.066 | state | Baseline pass |
| 8.066 | step | Pause the MLAG primary of pair A |
| 8.476 | guest pause | switch-a1: requesting a guest pause |
| 8.515 | host1-to-host2 | 196 pings lost at one ping every 100 ms, traffic stopped for 20.279 to 20.488 s, request absent at destination; lost requests seen at host1:eth1 196 of 196, host1:eth2 0 of 196, host2:eth1 162 of 196, host2:eth2 0 of 196, switch-a1:eth2 164 of 196, switch-a2:eth2 0 of 196, switch-b1:eth2 164 of 196, switch-b2:eth2 0 of 196 |
| 8.524 | host2-to-host1 | 196 pings lost at one ping every 100 ms, traffic stopped for 20.278 to 20.488 s, reply absent at source; lost requests seen at host1:eth1 29 of 196, host1:eth2 167 of 196, host2:eth1 29 of 196, host2:eth2 167 of 196, switch-a1:eth2 29 of 196, switch-a2:eth2 167 of 196, switch-b1:eth2 29 of 196, switch-b2:eth2 167 of 196; lost replies seen at host1:eth1 196 of 196, host1:eth2 0 of 196, host2:eth1 170 of 196, host2:eth2 0 of 196, switch-a1:eth2 172 of 196, switch-a2:eth2 0 of 196, switch-b1:eth2 172 of 196, switch-b2:eth2 0 of 196 |
| 8.534 | guest pause | switch-a1: QEMU reported the guest paused |
| 11.509 | host2 eth1 | eligible yes → no; between 11.309 and 11.559 s |
| 14.511 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:10:9e:03 → 00:00:00:00:00:00; between 14.310 and 14.566 s |
| 19.259 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 19.259 | switch-a2 log | bridge,warning "bridge" peer link down |
| 19.702 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 25.259 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.534 | step | Resume the same guest |
| 28.547 | guest pause | switch-a1: requesting guest resumption |
| 28.558 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.558 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.628 | guest pause | switch-a1: QEMU reported the guest running |
| 28.718 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:10:9e:03; between 28.517 and 28.783 s |
| 28.918 | host2 eth1 | aggregator 1 → 2; between 28.717 and 28.982 s |
| 29.118 | host2 eth1 | eligible no → yes; between 28.917 and 29.182 s |
| 29.702 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.377 | recovery | lab state after switch-a1 resumed: fail |
| 37.175 | recovery | lab state after switch-a1 resumed: pass |
| 37.221 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.222 | step | Verify the original paths |
| 57.222 | state | MLAG-state sampling stopped |
| 57.222 | state | host-bond sampling stopped |
| 57.223 | steps | last step ended |
| 58.115 | state | check after the steps: pass |
| 58.115 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.115 | state | All four switches run with spanning tree off. pass |
| 58.115 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.115 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.115 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.115 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.115 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.115 | streams | measurement ended; captures wait for final replies |
| 58.633 | stopped | captures and streams stopped |
| 58.657 | switch-a1 log | script,info networka freeze-a-primary end |
| 58.697 | switch-a2 log | script,info networka freeze-a-primary end |
| 58.742 | switch-b1 log | script,info networka freeze-a-primary end |
| 58.779 | switch-b2 log | script,info networka freeze-a-primary end |
| 58.780 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
