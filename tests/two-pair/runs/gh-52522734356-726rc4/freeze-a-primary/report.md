# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.018 s with carrier on all 3 data cables.
- The TAP interfaces counted 3 packets toward the paused guest and zero from it. They counted 751 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 59 s before the pause and 68 s after resume.
- All lab state checks passed 8.682 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 193 at one ping every 100 ms | 19.968 to 20.175 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 193 at one ping every 100 ms | 19.969 to 20.1761 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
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
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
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

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 242 frames (108 from 52:54:00:5d:fe:01, 134 from 52:54:00:e3:89:01), most in 10 s: 83, from 27.4949 s (Pause the MLAG primary of pair A), most in 1 s: 25 · pass.
- switch-a2:eth1 · 242 frames (108 from 52:54:00:5d:fe:01, 134 from 52:54:00:e3:89:01), most in 10 s: 83, from 27.4949 s (Pause the MLAG primary of pair A), most in 1 s: 25 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 286 frames (143 from 52:54:00:b3:4c:01, 143 from 52:54:00:dc:4f:01), most in 10 s: 56, from 13.015 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.
- switch-b2:eth1 · 286 frames (143 from 52:54:00:b3:4c:01, 143 from 52:54:00:dc:4f:01), most in 10 s: 56, from 13.015 s (Pause the MLAG primary of pair A), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 115 samples, 0 unreachable, longest interval 0.500251 s.
- switch-b1 · 115 samples, 0 unreachable, longest interval 0.500274 s.
- switch-b2 · 115 samples, 0 unreachable, longest interval 0.500398 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.280 | 3.720 | 224 | 171 |
| switch-a2 | ether2 | -0.280 | 3.720 | 27 | 37 |
| switch-a2 | ether3 | -0.280 | 3.720 | 48 | 48 |
| switch-a2 | ether4 | -0.280 | 3.720 | 53 | 46 |
| switch-a2 | host2 | -0.280 | 3.720 | 53 | 46 |
| switch-a2 | inter-pair | -0.280 | 3.720 | 48 | 48 |
| switch-a2 | lo | -0.280 | 3.720 | 1 | 1 |
| switch-a2 | mgmt | -0.280 | 3.720 | 226 | 168 |
| switch-b1 | ether1 | -0.280 | 3.720 | 212 | 157 |
| switch-b1 | ether2 | -0.280 | 3.720 | 46 | 29 |
| switch-b1 | ether3 | -0.280 | 3.720 | 96 | 92 |
| switch-b1 | ether4 | -0.280 | 3.720 | 96 | 93 |
| switch-b1 | host1 | -0.280 | 3.720 | 96 | 93 |
| switch-b1 | inter-pair | -0.280 | 3.720 | 96 | 92 |
| switch-b1 | lo | -0.280 | 3.720 | 1 | 1 |
| switch-b1 | mgmt | -0.280 | 3.720 | 214 | 152 |
| switch-b2 | ether1 | -0.280 | 3.721 | 206 | 162 |
| switch-b2 | ether2 | -0.280 | 3.721 | 29 | 47 |
| switch-b2 | ether3 | -0.280 | 3.721 | 49 | 50 |
| switch-b2 | ether4 | -0.280 | 3.721 | 54 | 47 |
| switch-b2 | host1 | -0.280 | 3.721 | 54 | 47 |
| switch-b2 | inter-pair | -0.280 | 3.721 | 49 | 50 |
| switch-b2 | lo | -0.280 | 3.721 | 1 | 1 |
| switch-b2 | mgmt | -0.280 | 3.721 | 208 | 157 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.720 | 7.720 | 57 | 53 |
| switch-a2 | ether2 | 3.720 | 7.720 | 9 | 11 |
| switch-a2 | ether3 | 3.720 | 7.720 | 43 | 43 |
| switch-a2 | ether4 | 3.720 | 7.720 | 42 | 42 |
| switch-a2 | host2 | 3.720 | 7.720 | 42 | 42 |
| switch-a2 | inter-pair | 3.720 | 7.720 | 43 | 43 |
| switch-a2 | mgmt | 3.720 | 7.720 | 57 | 53 |
| switch-b1 | ether1 | 3.720 | 7.720 | 61 | 48 |
| switch-b1 | ether2 | 3.720 | 7.720 | 10 | 8 |
| switch-b1 | ether3 | 3.720 | 7.720 | 83 | 83 |
| switch-b1 | ether4 | 3.720 | 7.720 | 82 | 82 |
| switch-b1 | host1 | 3.720 | 7.720 | 82 | 82 |
| switch-b1 | inter-pair | 3.720 | 7.720 | 83 | 83 |
| switch-b1 | mgmt | 3.720 | 7.720 | 61 | 48 |
| switch-b2 | ether1 | 3.721 | 7.720 | 61 | 57 |
| switch-b2 | ether2 | 3.721 | 7.720 | 8 | 10 |
| switch-b2 | ether3 | 3.721 | 7.720 | 43 | 43 |
| switch-b2 | ether4 | 3.721 | 7.720 | 42 | 42 |
| switch-b2 | host1 | 3.721 | 7.720 | 42 | 42 |
| switch-b2 | inter-pair | 3.721 | 7.720 | 43 | 43 |
| switch-b2 | mgmt | 3.721 | 7.720 | 61 | 57 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.720 | 28.220 | 316 | 277 |
| switch-a2 | ether2 | 7.720 | 28.220 | 27 | 1 |
| switch-a2 | ether3 | 7.720 | 28.220 | 371 | 210 |
| switch-a2 | ether4 | 7.720 | 28.220 | 210 | 373 |
| switch-a2 | bridge | 7.720 | 28.220 | 6 | 0 |
| switch-a2 | host2 | 7.720 | 28.220 | 210 | 373 |
| switch-a2 | inter-pair | 7.720 | 28.220 | 371 | 210 |
| switch-a2 | mgmt | 7.720 | 28.220 | 315 | 276 |
| switch-b1 | ether1 | 7.720 | 28.220 | 312 | 273 |
| switch-b1 | ether2 | 7.720 | 28.220 | 51 | 49 |
| switch-b1 | ether3 | 7.720 | 28.220 | 305 | 12 |
| switch-b1 | ether4 | 7.720 | 28.220 | 31 | 381 |
| switch-b1 | host1 | 7.720 | 28.220 | 31 | 381 |
| switch-b1 | inter-pair | 7.720 | 28.220 | 305 | 12 |
| switch-b1 | mgmt | 7.720 | 28.220 | 312 | 273 |
| switch-b2 | ether1 | 7.720 | 28.220 | 321 | 282 |
| switch-b2 | ether2 | 7.720 | 28.220 | 49 | 51 |
| switch-b2 | ether3 | 7.720 | 28.220 | 210 | 371 |
| switch-b2 | ether4 | 7.720 | 28.220 | 372 | 212 |
| switch-b2 | host1 | 7.720 | 28.220 | 372 | 212 |
| switch-b2 | inter-pair | 7.720 | 28.220 | 210 | 371 |
| switch-b2 | mgmt | 7.720 | 28.220 | 321 | 282 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.220 | 52.720 | 455 | 393 |
| switch-a2 | ether2 | 28.220 | 52.720 | 84 | 82 |
| switch-a2 | ether3 | 28.220 | 52.720 | 275 | 267 |
| switch-a2 | ether4 | 28.220 | 52.720 | 273 | 271 |
| switch-a2 | bridge | 28.220 | 52.720 | 2 | 0 |
| switch-a2 | host2 | 28.220 | 52.720 | 273 | 271 |
| switch-a2 | inter-pair | 28.220 | 52.720 | 275 | 267 |
| switch-a2 | lo | 28.220 | 52.720 | 1 | 1 |
| switch-a2 | mgmt | 28.220 | 52.720 | 457 | 395 |
| switch-b1 | ether1 | 28.220 | 52.720 | 462 | 390 |
| switch-b1 | ether2 | 28.220 | 52.720 | 69 | 69 |
| switch-b1 | ether3 | 28.220 | 52.720 | 534 | 522 |
| switch-b1 | ether4 | 28.220 | 52.720 | 524 | 531 |
| switch-b1 | host1 | 28.220 | 52.720 | 524 | 531 |
| switch-b1 | inter-pair | 28.220 | 52.720 | 534 | 522 |
| switch-b1 | lo | 28.220 | 52.720 | 1 | 1 |
| switch-b1 | mgmt | 28.220 | 52.720 | 464 | 392 |
| switch-b2 | ether1 | 28.220 | 52.720 | 469 | 406 |
| switch-b2 | ether2 | 28.220 | 52.720 | 69 | 69 |
| switch-b2 | ether3 | 28.220 | 52.720 | 267 | 275 |
| switch-b2 | ether4 | 28.220 | 52.720 | 278 | 264 |
| switch-b2 | host1 | 28.220 | 52.720 | 278 | 264 |
| switch-b2 | inter-pair | 28.220 | 52.720 | 267 | 275 |
| switch-b2 | lo | 28.220 | 52.720 | 1 | 1 |
| switch-b2 | mgmt | 28.220 | 52.720 | 471 | 408 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 52.720 | 56.720 | 63 | 50 |
| switch-a2 | ether2 | 52.720 | 56.720 | 10 | 12 |
| switch-a2 | ether3 | 52.720 | 56.720 | 43 | 42 |
| switch-a2 | ether4 | 52.720 | 56.720 | 43 | 43 |
| switch-a2 | host2 | 52.720 | 56.720 | 43 | 43 |
| switch-a2 | inter-pair | 52.720 | 56.720 | 43 | 42 |
| switch-a2 | mgmt | 52.720 | 56.720 | 63 | 50 |
| switch-b1 | ether1 | 52.720 | 56.720 | 66 | 51 |
| switch-b1 | ether2 | 52.720 | 56.720 | 12 | 10 |
| switch-b1 | ether3 | 52.720 | 56.720 | 82 | 82 |
| switch-b1 | ether4 | 52.720 | 56.720 | 82 | 82 |
| switch-b1 | host1 | 52.720 | 56.720 | 82 | 82 |
| switch-b1 | inter-pair | 52.720 | 56.720 | 82 | 82 |
| switch-b1 | mgmt | 52.720 | 56.720 | 66 | 50 |
| switch-b2 | ether1 | 52.720 | 56.721 | 67 | 56 |
| switch-b2 | ether2 | 52.720 | 56.721 | 10 | 12 |
| switch-b2 | ether3 | 52.720 | 56.721 | 42 | 43 |
| switch-b2 | ether4 | 52.720 | 56.721 | 43 | 43 |
| switch-b2 | host1 | 52.720 | 56.721 | 43 | 43 |
| switch-b2 | inter-pair | 52.720 | 56.721 | 42 | 43 |
| switch-b2 | mgmt | 52.720 | 56.721 | 67 | 56 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 287 samples, 0 unreachable, longest interval 0.201215 s.
- host2 · 287 samples, 0 unreachable, longest interval 0.200589 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.079 | 3.924 | 82 | 82 |
| host1 | eth2 | -0.079 | 3.924 | 43 | 46 |
| host2 | eth1 | -0.078 | 3.924 | 82 | 82 |
| host2 | eth2 | -0.078 | 3.924 | 43 | 48 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.924 | 7.926 | 82 | 81 |
| host1 | eth2 | 3.924 | 7.926 | 42 | 42 |
| host2 | eth1 | 3.924 | 7.926 | 81 | 81 |
| host2 | eth2 | 3.924 | 7.926 | 42 | 41 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.926 | 28.336 | 388 | 31 |
| host1 | eth2 | 7.926 | 28.336 | 215 | 386 |
| host2 | eth1 | 7.926 | 28.336 | 41 | 9 |
| host2 | eth2 | 7.926 | 28.336 | 384 | 219 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.336 | 52.948 | 523 | 524 |
| host1 | eth2 | 28.336 | 52.948 | 261 | 264 |
| host2 | eth1 | 28.336 | 52.947 | 496 | 830 |
| host2 | eth2 | 28.336 | 52.947 | 260 | 266 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 52.948 | 56.950 | 83 | 83 |
| host1 | eth2 | 52.948 | 56.950 | 43 | 43 |
| host2 | eth1 | 52.947 | 56.949 | 83 | 83 |
| host2 | eth2 | 52.947 | 56.949 | 43 | 42 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.636143 to 58.6193 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.436 | test | freeze-a-primary started in lab two-pair |
| -0.709 | state | lab state before the test, try 1: pass |
| -0.672 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.636 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.612 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.587 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.584 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.281 | state | check before the steps: pass |
| -0.281 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.281 | state | All four switches run with spanning tree off. pass |
| -0.281 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.281 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.281 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.281 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.281 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.281 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.281 | state | watching host bonds on host1, host2 |
| -0.280 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.280 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.280 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.279 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:dc:4f:03 |
| -0.279 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:dc:4f:03 |
| -0.278 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5d:fe:03 |
| -0.278 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5d:fe:03 |
| -0.112 | capture | started at host1:eth1 |
| -0.111 | capture | started at host2:bond0 |
| -0.111 | capture | started at host2:eth2 |
| -0.111 | capture | started at switch-a1:eth2 |
| -0.111 | capture | started at switch-b1:eth1 |
| -0.111 | capture | started at switch-b2:eth2 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.936 | quiet window | clean |
| 3.936 | step | Baseline |
| 7.982 | state | Baseline pass |
| 7.982 | step | Pause the MLAG primary of pair A |
| 8.353 | guest pause | switch-a1: requesting a guest pause |
| 8.405 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.414 | host1-to-host2 | 193 pings lost at one ping every 100 ms, traffic stopped for 19.968 to 20.175 s, request absent at destination; lost requests seen at host1:eth1 193 of 193, host1:eth2 0 of 193, host2:eth1 161 of 193, host2:eth2 0 of 193, switch-a1:eth2 161 of 193, switch-a2:eth2 0 of 193, switch-b1:eth2 161 of 193, switch-b2:eth2 0 of 193 |
| 8.422 | host2-to-host1 | 193 pings lost at one ping every 100 ms, traffic stopped for 19.969 to 20.176 s, reply absent at source; lost requests seen at host1:eth1 26 of 193, host1:eth2 167 of 193, host2:eth1 26 of 193, host2:eth2 167 of 193, switch-a1:eth2 26 of 193, switch-a2:eth2 167 of 193, switch-b1:eth2 26 of 193, switch-b2:eth2 167 of 193; lost replies seen at host1:eth1 193 of 193, host1:eth2 0 of 193, host2:eth1 162 of 193, host2:eth2 0 of 193, switch-a1:eth2 162 of 193, switch-a2:eth2 0 of 193, switch-b1:eth2 162 of 193, switch-b2:eth2 0 of 193 |
| 11.127 | host2 eth1 | eligible yes → no; between 10.927 and 11.182 s |
| 14.329 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:5d:fe:03 → 00:00:00:00:00:00; between 14.129 and 14.384 s |
| 14.496 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 14.496 | switch-a2 log | bridge,warning "bridge" peer link down |
| 14.720 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.495 | switch-a2 log | bridge,warning "bridge" peer link down |
| 26.495 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.406 | step | Resume the same guest |
| 28.414 | guest pause | switch-a1: requesting guest resumption |
| 28.418 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.418 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.475 | guest pause | switch-a1: QEMU reported the guest running |
| 28.536 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:5d:fe:03; between 28.335 and 28.585 s |
| 29.720 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.303 | recovery | lab state after switch-a1 resumed: error |
| 37.096 | recovery | lab state after switch-a1 resumed: pass |
| 37.141 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.141 | step | Verify the original paths |
| 57.142 | state | MLAG-state sampling stopped |
| 57.142 | state | host-bond sampling stopped |
| 57.143 | steps | last step ended |
| 58.048 | state | check after the steps: pass |
| 58.048 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.048 | state | All four switches run with spanning tree off. pass |
| 58.048 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.048 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 58.048 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.048 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.048 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.048 | streams | measurement ended; captures wait for final replies |
| 58.565 | stopped | captures and streams stopped |
| 58.595 | switch-a1 log | script,info networka freeze-a-primary end |
| 58.619 | switch-a2 log | script,info networka freeze-a-primary end |
| 58.653 | switch-b1 log | script,info networka freeze-a-primary end |
| 58.681 | switch-b2 log | script,info networka freeze-a-primary end |
| 58.686 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
