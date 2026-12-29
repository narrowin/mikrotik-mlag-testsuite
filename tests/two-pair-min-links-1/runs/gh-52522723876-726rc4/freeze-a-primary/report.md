# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.025 s with carrier on all 3 data cables.
- The TAP interfaces counted 3 packets toward the paused guest and zero from it. They counted 772 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 61 s before the pause and 70 s after resume.
- All lab state checks passed 8.961 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.281 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 193 at one ping every 100 ms | 19.967 to 20.176 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.281 s | fail |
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

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 261 frames (134 from 52:54:00:3f:07:01, 127 from 52:54:00:91:f0:01), most in 10 s: 86, from 27.9074 s (Pause the MLAG primary of pair A), most in 1 s: 31 · pass.
- switch-a2:eth1 · 261 frames (134 from 52:54:00:3f:07:01, 127 from 52:54:00:91:f0:01), most in 10 s: 86, from 27.9074 s (Pause the MLAG primary of pair A), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 290 frames (145 from 52:54:00:43:65:01, 145 from 52:54:00:5d:f3:01), most in 10 s: 66, from 19.7385 s (Pause the MLAG primary of pair A), most in 1 s: 20 · pass.
- switch-b2:eth1 · 290 frames (145 from 52:54:00:43:65:01, 145 from 52:54:00:5d:f3:01), most in 10 s: 66, from 19.7385 s (Pause the MLAG primary of pair A), most in 1 s: 20 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.500098 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500154 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500278 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.297 | 3.703 | 210 | 170 |
| switch-a2 | ether2 | -0.297 | 3.703 | 46 | 68 |
| switch-a2 | ether3 | -0.297 | 3.703 | 51 | 51 |
| switch-a2 | ether4 | -0.297 | 3.703 | 55 | 49 |
| switch-a2 | host2 | -0.297 | 3.703 | 55 | 49 |
| switch-a2 | inter-pair | -0.297 | 3.703 | 51 | 51 |
| switch-a2 | lo | -0.297 | 3.703 | 1 | 1 |
| switch-a2 | mgmt | -0.297 | 3.703 | 212 | 164 |
| switch-b1 | ether1 | -0.297 | 3.703 | 219 | 162 |
| switch-b1 | ether2 | -0.297 | 3.703 | 29 | 25 |
| switch-b1 | ether3 | -0.297 | 3.703 | 87 | 85 |
| switch-b1 | ether4 | -0.297 | 3.703 | 90 | 82 |
| switch-b1 | host1 | -0.297 | 3.703 | 90 | 82 |
| switch-b1 | inter-pair | -0.297 | 3.703 | 87 | 85 |
| switch-b1 | lo | -0.297 | 3.703 | 1 | 1 |
| switch-b1 | mgmt | -0.297 | 3.703 | 221 | 161 |
| switch-b2 | ether1 | -0.296 | 3.704 | 215 | 168 |
| switch-b2 | ether2 | -0.296 | 3.704 | 25 | 30 |
| switch-b2 | ether3 | -0.296 | 3.704 | 48 | 47 |
| switch-b2 | ether4 | -0.296 | 3.704 | 52 | 45 |
| switch-b2 | host1 | -0.296 | 3.704 | 52 | 45 |
| switch-b2 | inter-pair | -0.296 | 3.704 | 48 | 47 |
| switch-b2 | lo | -0.296 | 3.704 | 1 | 1 |
| switch-b2 | mgmt | -0.296 | 3.704 | 217 | 168 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.703 | 7.703 | 61 | 53 |
| switch-a2 | ether2 | 3.703 | 7.703 | 9 | 11 |
| switch-a2 | ether3 | 3.703 | 7.703 | 43 | 42 |
| switch-a2 | ether4 | 3.703 | 7.703 | 42 | 43 |
| switch-a2 | host2 | 3.703 | 7.703 | 42 | 43 |
| switch-a2 | inter-pair | 3.703 | 7.703 | 43 | 42 |
| switch-a2 | mgmt | 3.703 | 7.703 | 61 | 53 |
| switch-b1 | ether1 | 3.703 | 7.703 | 48 | 44 |
| switch-b1 | ether2 | 3.703 | 7.703 | 9 | 8 |
| switch-b1 | ether3 | 3.703 | 7.703 | 61 | 61 |
| switch-b1 | ether4 | 3.703 | 7.703 | 61 | 62 |
| switch-b1 | host1 | 3.703 | 7.703 | 61 | 62 |
| switch-b1 | inter-pair | 3.703 | 7.703 | 61 | 61 |
| switch-b1 | mgmt | 3.703 | 7.703 | 47 | 43 |
| switch-b2 | ether1 | 3.704 | 7.704 | 62 | 60 |
| switch-b2 | ether2 | 3.704 | 7.704 | 10 | 12 |
| switch-b2 | ether3 | 3.704 | 7.704 | 42 | 43 |
| switch-b2 | ether4 | 3.704 | 7.704 | 43 | 43 |
| switch-b2 | host1 | 3.704 | 7.704 | 43 | 43 |
| switch-b2 | inter-pair | 3.704 | 7.704 | 42 | 43 |
| switch-b2 | mgmt | 3.704 | 7.704 | 62 | 60 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.703 | 28.203 | 324 | 279 |
| switch-a2 | ether2 | 7.703 | 28.203 | 39 | 3 |
| switch-a2 | ether3 | 7.703 | 28.203 | 375 | 210 |
| switch-a2 | ether4 | 7.703 | 28.203 | 211 | 376 |
| switch-a2 | bridge | 7.703 | 28.203 | 2 | 0 |
| switch-a2 | host2 | 7.703 | 28.203 | 218 | 380 |
| switch-a2 | inter-pair | 7.703 | 28.203 | 383 | 213 |
| switch-a2 | mgmt | 7.703 | 28.203 | 323 | 277 |
| switch-b1 | ether1 | 7.703 | 28.203 | 345 | 300 |
| switch-b1 | ether2 | 7.703 | 28.203 | 57 | 50 |
| switch-b1 | ether3 | 7.703 | 28.203 | 336 | 37 |
| switch-b1 | ether4 | 7.703 | 28.203 | 59 | 406 |
| switch-b1 | host1 | 7.703 | 28.203 | 59 | 406 |
| switch-b1 | inter-pair | 7.703 | 28.203 | 336 | 37 |
| switch-b1 | lo | 7.703 | 28.203 | 1 | 1 |
| switch-b1 | mgmt | 7.703 | 28.203 | 347 | 302 |
| switch-b2 | ether1 | 7.704 | 28.204 | 326 | 288 |
| switch-b2 | ether2 | 7.704 | 28.204 | 48 | 54 |
| switch-b2 | ether3 | 7.704 | 28.204 | 210 | 375 |
| switch-b2 | ether4 | 7.704 | 28.204 | 375 | 211 |
| switch-b2 | host1 | 7.704 | 28.204 | 375 | 211 |
| switch-b2 | inter-pair | 7.704 | 28.204 | 210 | 375 |
| switch-b2 | mgmt | 7.704 | 28.204 | 326 | 287 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.203 | 53.203 | 486 | 417 |
| switch-a2 | ether2 | 28.203 | 53.203 | 70 | 104 |
| switch-a2 | ether3 | 28.203 | 53.203 | 278 | 267 |
| switch-a2 | ether4 | 28.203 | 53.203 | 277 | 275 |
| switch-a2 | bridge | 28.203 | 53.203 | 4 | 0 |
| switch-a2 | host2 | 28.203 | 53.203 | 270 | 271 |
| switch-a2 | inter-pair | 28.203 | 53.203 | 270 | 264 |
| switch-a2 | lo | 28.203 | 53.203 | 1 | 1 |
| switch-a2 | mgmt | 28.203 | 53.203 | 488 | 419 |
| switch-b1 | ether1 | 28.203 | 53.203 | 481 | 412 |
| switch-b1 | ether2 | 28.203 | 53.203 | 71 | 75 |
| switch-b1 | ether3 | 28.203 | 53.203 | 525 | 512 |
| switch-b1 | ether4 | 28.203 | 53.203 | 511 | 527 |
| switch-b1 | host1 | 28.203 | 53.203 | 511 | 527 |
| switch-b1 | inter-pair | 28.203 | 53.203 | 525 | 512 |
| switch-b1 | mgmt | 28.203 | 53.203 | 481 | 412 |
| switch-b2 | ether1 | 28.204 | 53.204 | 488 | 428 |
| switch-b2 | ether2 | 28.204 | 53.204 | 75 | 71 |
| switch-b2 | ether3 | 28.204 | 53.204 | 267 | 278 |
| switch-b2 | ether4 | 28.204 | 53.204 | 280 | 264 |
| switch-b2 | host1 | 28.204 | 53.204 | 280 | 264 |
| switch-b2 | inter-pair | 28.204 | 53.204 | 267 | 278 |
| switch-b2 | lo | 28.204 | 53.204 | 1 | 1 |
| switch-b2 | mgmt | 28.204 | 53.204 | 490 | 430 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.203 | 57.203 | 68 | 57 |
| switch-a2 | ether2 | 53.203 | 57.203 | 10 | 10 |
| switch-a2 | ether3 | 53.203 | 57.203 | 42 | 43 |
| switch-a2 | ether4 | 53.203 | 57.203 | 43 | 43 |
| switch-a2 | host2 | 53.203 | 57.203 | 43 | 43 |
| switch-a2 | inter-pair | 53.203 | 57.203 | 42 | 43 |
| switch-a2 | mgmt | 53.203 | 57.203 | 68 | 57 |
| switch-b1 | ether1 | 53.203 | 57.203 | 65 | 54 |
| switch-b1 | ether2 | 53.203 | 57.203 | 10 | 10 |
| switch-b1 | ether3 | 53.203 | 57.203 | 81 | 81 |
| switch-b1 | ether4 | 53.203 | 57.203 | 81 | 81 |
| switch-b1 | host1 | 53.203 | 57.203 | 81 | 81 |
| switch-b1 | inter-pair | 53.203 | 57.203 | 81 | 81 |
| switch-b1 | mgmt | 53.203 | 57.203 | 65 | 54 |
| switch-b2 | ether1 | 53.204 | 57.204 | 69 | 61 |
| switch-b2 | ether2 | 53.204 | 57.204 | 10 | 10 |
| switch-b2 | ether3 | 53.204 | 57.204 | 43 | 42 |
| switch-b2 | ether4 | 53.204 | 57.204 | 43 | 43 |
| switch-b2 | host1 | 53.204 | 57.204 | 43 | 43 |
| switch-b2 | inter-pair | 53.204 | 57.204 | 43 | 42 |
| switch-b2 | mgmt | 53.204 | 57.204 | 69 | 61 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 290 samples, 0 unreachable, longest interval 0.201889 s.
- host2 · 290 samples, 0 unreachable, longest interval 0.200758 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.096 | 3.906 | 82 | 81 |
| host1 | eth2 | -0.096 | 3.906 | 43 | 48 |
| host2 | eth1 | -0.093 | 3.910 | 82 | 82 |
| host2 | eth2 | -0.093 | 3.910 | 43 | 46 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.906 | 7.908 | 82 | 81 |
| host1 | eth2 | 3.906 | 7.908 | 42 | 42 |
| host2 | eth1 | 3.910 | 7.912 | 81 | 82 |
| host2 | eth2 | 3.910 | 7.912 | 42 | 42 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.908 | 28.318 | 392 | 33 |
| host1 | eth2 | 7.908 | 28.318 | 215 | 388 |
| host2 | eth1 | 7.912 | 28.321 | 37 | 10 |
| host2 | eth2 | 7.912 | 28.321 | 386 | 219 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.318 | 53.530 | 533 | 529 |
| host1 | eth2 | 28.318 | 53.530 | 268 | 275 |
| host2 | eth1 | 28.321 | 53.531 | 502 | 837 |
| host2 | eth2 | 28.321 | 53.531 | 273 | 276 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.530 | 57.532 | 79 | 85 |
| host1 | eth2 | 53.530 | 57.532 | 41 | 42 |
| host2 | eth1 | 53.531 | 57.532 | 80 | 84 |
| host2 | eth2 | 53.531 | 57.532 | 41 | 42 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.715149 to 59.109 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.593 | test | freeze-a-primary started in lab two-pair-min-links-1 |
| -0.778 | state | lab state before the test, try 1: pass |
| -0.755 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.715 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.677 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.645 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.644 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.298 | state | check before the steps: pass |
| -0.298 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.298 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.298 | state | All four switches run with spanning tree off. pass |
| -0.298 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.298 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.298 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.298 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.298 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.297 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.297 | state | watching host bonds on host1, host2 |
| -0.297 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.297 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.296 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5d:f3:03 |
| -0.296 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:5d:f3:03 |
| -0.296 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.293 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:91:f0:03 |
| -0.293 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:91:f0:03 |
| -0.114 | capture | started at host1:bond0 |
| -0.114 | capture | started at host1:eth1 |
| -0.114 | capture | started at host1:eth2 |
| -0.114 | capture | started at host1:via-secondaries |
| -0.114 | capture | started at host2:bond0 |
| -0.114 | capture | started at host2:eth1 |
| -0.114 | capture | started at host2:eth2 |
| -0.114 | capture | started at switch-a1:eth1 |
| -0.114 | capture | started at switch-a1:eth2 |
| -0.114 | capture | started at switch-a2:eth2 |
| -0.114 | capture | started at switch-b1:eth1 |
| -0.113 | capture | started at switch-b1:eth2 |
| -0.113 | capture | started at switch-b2:eth2 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.997 | quiet window | clean |
| 3.997 | step | Baseline |
| 8.044 | state | Baseline pass |
| 8.044 | step | Pause the MLAG primary of pair A |
| 8.445 | guest pause | switch-a1: requesting a guest pause |
| 8.499 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.509 | host1-to-host2 | 194 pings lost at one ping every 100 ms, traffic stopped for 20.072 to 20.281 s, request absent at destination; lost requests seen at host1:eth1 194 of 194, host1:eth2 0 of 194, host2:eth1 162 of 194, host2:eth2 0 of 194, switch-a1:eth2 162 of 194, switch-a2:eth2 0 of 194, switch-b1:eth2 162 of 194, switch-b2:eth2 0 of 194 |
| 8.518 | host2-to-host1 | 193 pings lost at one ping every 100 ms, traffic stopped for 19.967 to 20.176 s, reply absent at source; lost requests seen at host1:eth1 21 of 193, host1:eth2 172 of 193, host2:eth1 21 of 193, host2:eth2 172 of 193, switch-a1:eth2 21 of 193, switch-a2:eth2 172 of 193, switch-b1:eth2 21 of 193, switch-b2:eth2 172 of 193; lost replies seen at host1:eth1 193 of 193, host1:eth2 0 of 193, host2:eth1 161 of 193, host2:eth2 0 of 193, switch-a1:eth2 161 of 193, switch-a2:eth2 0 of 193, switch-b1:eth2 161 of 193, switch-b2:eth2 0 of 193 |
| 10.714 | host2 eth1 | eligible yes → no; between 10.513 and 10.768 s |
| 13.915 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:91:f0:03 → 00:00:00:00:00:00; between 13.714 and 13.980 s |
| 21.909 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 21.909 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.203 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 27.908 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.500 | step | Resume the same guest |
| 28.511 | guest pause | switch-a1: requesting guest resumption |
| 28.522 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.522 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.571 | guest pause | switch-a1: QEMU reported the guest running |
| 28.721 | host2 eth1 | partner system 00:00:00:00:00:00 → 52:54:00:91:f0:03; between 28.520 and 28.785 s |
| 28.921 | host2 eth1 | aggregator 2 → 1, eligible no → yes; between 28.720 and 28.970 s |
| 29.703 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.551 | recovery | lab state after switch-a1 resumed: fail |
| 37.473 | recovery | lab state after switch-a1 resumed: pass |
| 37.532 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.532 | step | Verify the original paths |
| 57.533 | state | MLAG-state sampling stopped |
| 57.586 | state | host-bond sampling stopped |
| 57.587 | steps | last step ended |
| 58.528 | state | check after the steps: pass |
| 58.528 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.528 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.528 | state | All four switches run with spanning tree off. pass |
| 58.528 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.528 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.528 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.528 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.528 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.528 | streams | measurement ended; captures wait for final replies |
| 59.048 | stopped | captures and streams stopped |
| 59.075 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.109 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.138 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.164 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.165 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
