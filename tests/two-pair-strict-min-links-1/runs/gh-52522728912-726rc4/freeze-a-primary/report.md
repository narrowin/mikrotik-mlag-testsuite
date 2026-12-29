# PASS — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.025 s with carrier on all 3 data cables.
- The TAP interfaces counted 3 packets toward the paused guest and zero from it. They counted 483 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 59 s before the pause and 69 s after resume.
- All lab state checks passed 9.088 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 31 at one ping every 100 ms | 3.12103 to 3.32802 s | pass |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 31 at one ping every 100 ms | 3.12002 to 3.32702 s | pass |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208031 s | pass |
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
- switch-a1:eth1 · 299 frames (169 from 52:54:00:41:53:01, 130 from 52:54:00:44:e6:01), most in 10 s: 121, from 28.5926 s (Resume the same guest), most in 1 s: 65 · pass.
- switch-a2:eth1 · 299 frames (169 from 52:54:00:41:53:01, 130 from 52:54:00:44:e6:01), most in 10 s: 121, from 28.5926 s (Resume the same guest), most in 1 s: 65 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 284 frames (142 from 52:54:00:3e:3f:01, 142 from 52:54:00:7c:b8:01), most in 10 s: 56, from 20.1143 s (Pause the MLAG primary of pair A), most in 1 s: 12 · pass.
- switch-b2:eth1 · 284 frames (142 from 52:54:00:3e:3f:01, 142 from 52:54:00:7c:b8:01), most in 10 s: 56, from 20.1143 s (Pause the MLAG primary of pair A), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 117 samples, 0 unreachable, longest interval 0.500159 s.
- switch-b1 · 117 samples, 0 unreachable, longest interval 0.500275 s.
- switch-b2 · 117 samples, 0 unreachable, longest interval 0.500629 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.293 | 3.707 | 206 | 161 |
| switch-a2 | ether2 | -0.293 | 3.707 | 29 | 33 |
| switch-a2 | ether3 | -0.293 | 3.707 | 52 | 49 |
| switch-a2 | ether4 | -0.293 | 3.707 | 53 | 46 |
| switch-a2 | host2 | -0.293 | 3.707 | 53 | 46 |
| switch-a2 | inter-pair | -0.293 | 3.707 | 52 | 49 |
| switch-a2 | lo | -0.293 | 3.707 | 1 | 1 |
| switch-a2 | mgmt | -0.293 | 3.707 | 208 | 159 |
| switch-b1 | ether1 | -0.293 | 3.708 | 226 | 163 |
| switch-b1 | ether2 | -0.293 | 3.708 | 30 | 28 |
| switch-b1 | ether3 | -0.293 | 3.708 | 85 | 84 |
| switch-b1 | ether4 | -0.293 | 3.708 | 88 | 82 |
| switch-b1 | host1 | -0.293 | 3.708 | 88 | 82 |
| switch-b1 | inter-pair | -0.293 | 3.708 | 85 | 84 |
| switch-b1 | lo | -0.293 | 3.708 | 1 | 1 |
| switch-b1 | mgmt | -0.293 | 3.708 | 228 | 163 |
| switch-b2 | ether1 | -0.292 | 3.708 | 201 | 156 |
| switch-b2 | ether2 | -0.292 | 3.708 | 28 | 31 |
| switch-b2 | ether3 | -0.292 | 3.708 | 47 | 51 |
| switch-b2 | ether4 | -0.292 | 3.708 | 53 | 44 |
| switch-b2 | host1 | -0.292 | 3.708 | 53 | 44 |
| switch-b2 | inter-pair | -0.292 | 3.708 | 47 | 51 |
| switch-b2 | lo | -0.292 | 3.708 | 1 | 1 |
| switch-b2 | mgmt | -0.292 | 3.708 | 203 | 155 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.707 | 7.707 | 61 | 60 |
| switch-a2 | ether2 | 3.707 | 7.707 | 8 | 10 |
| switch-a2 | ether3 | 3.707 | 7.707 | 44 | 43 |
| switch-a2 | ether4 | 3.707 | 7.707 | 43 | 43 |
| switch-a2 | host2 | 3.707 | 7.707 | 43 | 43 |
| switch-a2 | inter-pair | 3.707 | 7.707 | 44 | 43 |
| switch-a2 | mgmt | 3.707 | 7.707 | 61 | 59 |
| switch-b1 | ether1 | 3.708 | 7.707 | 61 | 56 |
| switch-b1 | ether2 | 3.708 | 7.707 | 12 | 10 |
| switch-b1 | ether3 | 3.708 | 7.707 | 84 | 82 |
| switch-b1 | ether4 | 3.708 | 7.707 | 82 | 84 |
| switch-b1 | host1 | 3.708 | 7.707 | 82 | 84 |
| switch-b1 | inter-pair | 3.708 | 7.707 | 84 | 82 |
| switch-b1 | mgmt | 3.708 | 7.707 | 61 | 56 |
| switch-b2 | ether1 | 3.708 | 7.708 | 63 | 59 |
| switch-b2 | ether2 | 3.708 | 7.708 | 10 | 12 |
| switch-b2 | ether3 | 3.708 | 7.708 | 43 | 44 |
| switch-b2 | ether4 | 3.708 | 7.708 | 43 | 43 |
| switch-b2 | host1 | 3.708 | 7.708 | 43 | 43 |
| switch-b2 | inter-pair | 3.708 | 7.708 | 43 | 44 |
| switch-b2 | mgmt | 3.708 | 7.708 | 63 | 59 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.707 | 28.207 | 324 | 275 |
| switch-a2 | ether2 | 7.707 | 28.207 | 44 | 5 |
| switch-a2 | ether3 | 7.707 | 28.207 | 521 | 520 |
| switch-a2 | ether4 | 7.707 | 28.207 | 520 | 522 |
| switch-a2 | bridge | 7.707 | 28.207 | 2 | 0 |
| switch-a2 | host2 | 7.707 | 28.207 | 520 | 522 |
| switch-a2 | inter-pair | 7.707 | 28.207 | 521 | 520 |
| switch-a2 | mgmt | 7.707 | 28.207 | 324 | 275 |
| switch-b1 | ether1 | 7.707 | 28.207 | 324 | 276 |
| switch-b1 | ether2 | 7.707 | 28.207 | 360 | 49 |
| switch-b1 | ether3 | 7.707 | 28.207 | 56 | 18 |
| switch-b1 | ether4 | 7.707 | 28.207 | 35 | 378 |
| switch-b1 | host1 | 7.707 | 28.207 | 35 | 378 |
| switch-b1 | inter-pair | 7.707 | 28.207 | 56 | 18 |
| switch-b1 | mgmt | 7.707 | 28.207 | 323 | 274 |
| switch-b2 | ether1 | 7.708 | 28.208 | 325 | 274 |
| switch-b2 | ether2 | 7.708 | 28.208 | 49 | 360 |
| switch-b2 | ether3 | 7.708 | 28.208 | 520 | 521 |
| switch-b2 | ether4 | 7.708 | 28.208 | 521 | 211 |
| switch-b2 | host1 | 7.708 | 28.208 | 521 | 211 |
| switch-b2 | inter-pair | 7.708 | 28.208 | 520 | 521 |
| switch-b2 | mgmt | 7.708 | 28.208 | 325 | 274 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.207 | 53.707 | 508 | 435 |
| switch-a2 | ether2 | 28.207 | 53.707 | 100 | 102 |
| switch-a2 | ether3 | 28.207 | 53.707 | 303 | 301 |
| switch-a2 | ether4 | 28.207 | 53.707 | 305 | 298 |
| switch-a2 | bridge | 28.207 | 53.707 | 4 | 0 |
| switch-a2 | host2 | 28.207 | 53.707 | 305 | 298 |
| switch-a2 | inter-pair | 28.207 | 53.707 | 303 | 301 |
| switch-a2 | lo | 28.207 | 53.707 | 1 | 1 |
| switch-a2 | mgmt | 28.207 | 53.707 | 509 | 436 |
| switch-b1 | ether1 | 28.207 | 53.707 | 496 | 427 |
| switch-b1 | ether2 | 28.207 | 53.707 | 92 | 70 |
| switch-b1 | ether3 | 28.207 | 53.707 | 504 | 534 |
| switch-b1 | ether4 | 28.207 | 53.707 | 507 | 525 |
| switch-b1 | host1 | 28.207 | 53.707 | 507 | 525 |
| switch-b1 | inter-pair | 28.207 | 53.707 | 504 | 534 |
| switch-b1 | lo | 28.207 | 53.707 | 1 | 1 |
| switch-b1 | mgmt | 28.207 | 53.707 | 498 | 429 |
| switch-b2 | ether1 | 28.208 | 53.708 | 501 | 433 |
| switch-b2 | ether2 | 28.208 | 53.708 | 70 | 92 |
| switch-b2 | ether3 | 28.208 | 53.708 | 301 | 303 |
| switch-b2 | ether4 | 28.208 | 53.708 | 306 | 275 |
| switch-b2 | host1 | 28.208 | 53.708 | 306 | 275 |
| switch-b2 | inter-pair | 28.208 | 53.708 | 301 | 303 |
| switch-b2 | lo | 28.208 | 53.708 | 1 | 1 |
| switch-b2 | mgmt | 28.208 | 53.708 | 503 | 434 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.707 | 57.707 | 67 | 58 |
| switch-a2 | ether2 | 53.707 | 57.707 | 9 | 12 |
| switch-a2 | ether3 | 53.707 | 57.707 | 42 | 42 |
| switch-a2 | ether4 | 53.707 | 57.707 | 43 | 43 |
| switch-a2 | host2 | 53.707 | 57.707 | 43 | 43 |
| switch-a2 | inter-pair | 53.707 | 57.707 | 42 | 42 |
| switch-a2 | mgmt | 53.707 | 57.707 | 67 | 58 |
| switch-b1 | ether1 | 53.707 | 57.707 | 61 | 52 |
| switch-b1 | ether2 | 53.707 | 57.707 | 13 | 10 |
| switch-b1 | ether3 | 53.707 | 57.707 | 82 | 81 |
| switch-b1 | ether4 | 53.707 | 57.707 | 82 | 83 |
| switch-b1 | host1 | 53.707 | 57.707 | 82 | 83 |
| switch-b1 | inter-pair | 53.707 | 57.707 | 82 | 81 |
| switch-b1 | mgmt | 53.707 | 57.707 | 61 | 52 |
| switch-b2 | ether1 | 53.708 | 57.708 | 65 | 57 |
| switch-b2 | ether2 | 53.708 | 57.708 | 10 | 13 |
| switch-b2 | ether3 | 53.708 | 57.708 | 42 | 42 |
| switch-b2 | ether4 | 53.708 | 57.708 | 42 | 43 |
| switch-b2 | host1 | 53.708 | 57.708 | 42 | 43 |
| switch-b2 | inter-pair | 53.708 | 57.708 | 42 | 42 |
| switch-b2 | mgmt | 53.708 | 57.708 | 65 | 57 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 290 samples, 0 unreachable, longest interval 0.200365 s.
- host2 · 290 samples, 0 unreachable, longest interval 0.203097 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.092 | 3.910 | 82 | 87 |
| host1 | eth2 | -0.092 | 3.910 | 43 | 47 |
| host2 | eth1 | -0.091 | 3.914 | 82 | 84 |
| host2 | eth2 | -0.091 | 3.914 | 43 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.910 | 7.912 | 82 | 80 |
| host1 | eth2 | 3.910 | 7.912 | 42 | 42 |
| host2 | eth1 | 3.914 | 7.917 | 80 | 82 |
| host2 | eth2 | 3.914 | 7.917 | 42 | 42 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.912 | 28.522 | 392 | 32 |
| host1 | eth2 | 7.912 | 28.522 | 219 | 550 |
| host2 | eth1 | 7.917 | 28.525 | 49 | 13 |
| host2 | eth2 | 7.917 | 28.525 | 547 | 550 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.522 | 53.532 | 505 | 504 |
| host1 | eth2 | 28.522 | 53.532 | 264 | 274 |
| host2 | eth1 | 28.525 | 53.535 | 498 | 539 |
| host2 | eth2 | 28.525 | 53.535 | 270 | 272 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.532 | 57.534 | 83 | 82 |
| host1 | eth2 | 53.532 | 57.534 | 43 | 42 |
| host2 | eth1 | 53.535 | 57.538 | 81 | 82 |
| host2 | eth2 | 53.535 | 57.538 | 42 | 42 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.725882 to 59.2823 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.636 | test | freeze-a-primary started in lab two-pair-strict-min-links-1 |
| -0.797 | state | lab state before the test, try 1: pass |
| -0.770 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.726 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.681 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.641 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.636 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.294 | state | check before the steps: pass |
| -0.294 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.294 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.294 | state | All four switches run with spanning tree off. pass |
| -0.294 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.294 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.294 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.294 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.294 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.293 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.293 | state | watching host bonds on host1, host2 |
| -0.293 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.293 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.292 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.292 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:3e:3f:03 |
| -0.292 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:3e:3f:03 |
| -0.291 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:44:e6:03 |
| -0.291 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:44:e6:03 |
| -0.115 | capture | started at host1:eth1 |
| -0.114 | capture | started at switch-a2:eth1 |
| -0.114 | capture | started at switch-a2:eth2 |
| -0.114 | capture | started at switch-b2:eth1 |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host1:eth2 |
| -0.064 | capture | started at host1:via-secondaries |
| -0.064 | capture | started at host2:bond0 |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a1:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.058 | quiet window | clean |
| 4.059 | step | Baseline |
| 8.106 | state | Baseline pass |
| 8.106 | step | Pause the MLAG primary of pair A |
| 8.522 | guest pause | switch-a1: requesting a guest pause |
| 8.577 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.603 | host2-to-host1 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.327 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 31, host1:eth2 2 of 31, host2:eth1 29 of 31, host2:eth2 2 of 31, switch-a1:eth2 29 of 31, switch-a2:eth2 2 of 31, switch-b1:eth2 29 of 31, switch-b2:eth2 2 of 31; lost replies seen at host1:eth1 2 of 31, host1:eth2 0 of 31, host2:eth1 2 of 31, host2:eth2 0 of 31, switch-a1:eth2 2 of 31, switch-a2:eth2 0 of 31, switch-b1:eth2 2 of 31, switch-b2:eth2 0 of 31 |
| 8.611 | host1-to-host2 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.121 to 3.328 s, request absent at destination; lost requests seen at host1:eth1 31 of 31, host1:eth2 0 of 31, host2:eth1 30 of 31, host2:eth2 0 of 31, switch-a1:eth2 30 of 31, switch-a2:eth2 0 of 31, switch-b1:eth2 30 of 31, switch-b2:eth2 0 of 31 |
| 11.518 | host2 eth1 | eligible yes → no; between 11.317 and 11.583 s |
| 11.730 | switch-b1 log | interface,info inter-pair link down |
| 14.719 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:44:e6:03 → 00:00:00:00:00:00; between 14.519 and 14.784 s |
| 22.952 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.952 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.207 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.578 | step | Resume the same guest |
| 28.590 | guest pause | switch-a1: requesting guest resumption |
| 28.595 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.595 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.646 | guest pause | switch-a1: QEMU reported the guest running |
| 28.891 | switch-b1 log | interface,info inter-pair link up |
| 28.923 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 1 of 1, switch-a2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1 |
| 28.925 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:44:e6:03; between 28.725 and 28.972 s |
| 28.963 | switch-a2 log | bridge,warning "bridge" peer link down |
| 29.325 | host2 eth1 | eligible no → yes; between 29.125 and 29.390 s |
| 30.207 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.664 | recovery | lab state after switch-a1 resumed: fail |
| 37.678 | recovery | lab state after switch-a1 resumed: pass |
| 37.726 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.726 | step | Verify the original paths |
| 57.727 | state | MLAG-state sampling stopped |
| 57.727 | state | host-bond sampling stopped |
| 57.727 | steps | last step ended |
| 58.678 | state | check after the steps: pass |
| 58.678 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.678 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.678 | state | All four switches run with spanning tree off. pass |
| 58.678 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 58.678 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.678 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.678 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.678 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.678 | streams | measurement ended; captures wait for final replies |
| 59.198 | stopped | captures and streams stopped |
| 59.235 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.282 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.315 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.346 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.349 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
