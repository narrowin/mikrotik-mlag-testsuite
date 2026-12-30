# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.021 s with carrier on all 3 data cables.
- The TAP interfaces counted 3 packets toward the paused guest and zero from it. They counted 754 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 53 s before the pause and 62 s after resume.
- All lab state checks passed 8.634 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.28 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.28 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.28 s | fail |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.28 s | fail |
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
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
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
- switch-a1:eth1 · 289 frames (126 from 52:54:00:c1:08:01, 163 from 52:54:00:ea:c7:01), most in 10 s: 117, from 28.4061 s (Resume the same guest), most in 1 s: 61 · pass.
- switch-a2:eth1 · 289 frames (126 from 52:54:00:c1:08:01, 163 from 52:54:00:ea:c7:01), most in 10 s: 117, from 28.4061 s (Resume the same guest), most in 1 s: 61 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 292 frames (146 from 52:54:00:0c:e1:01, 146 from 52:54:00:69:f9:01), most in 10 s: 60, from 19.3745 s (Pause the MLAG primary of pair A), most in 1 s: 20 · pass.
- switch-b2:eth1 · 292 frames (146 from 52:54:00:0c:e1:01, 146 from 52:54:00:69:f9:01), most in 10 s: 60, from 19.3746 s (Pause the MLAG primary of pair A), most in 1 s: 20 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 115 samples, 0 unreachable, longest interval 0.500091 s.
- switch-b1 · 115 samples, 0 unreachable, longest interval 0.500054 s.
- switch-b2 · 115 samples, 0 unreachable, longest interval 0.500445 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.230 | 3.770 | 179 | 135 |
| switch-a2 | ether2 | -0.230 | 3.770 | 15 | 18 |
| switch-a2 | ether3 | -0.230 | 3.770 | 47 | 41 |
| switch-a2 | ether4 | -0.230 | 3.770 | 46 | 41 |
| switch-a2 | host2 | -0.230 | 3.770 | 46 | 41 |
| switch-a2 | inter-pair | -0.230 | 3.770 | 47 | 41 |
| switch-a2 | lo | -0.230 | 3.770 | 1 | 1 |
| switch-a2 | mgmt | -0.230 | 3.770 | 181 | 137 |
| switch-b1 | ether1 | -0.229 | 3.771 | 191 | 140 |
| switch-b1 | ether2 | -0.229 | 3.771 | 19 | 16 |
| switch-b1 | ether3 | -0.229 | 3.771 | 85 | 79 |
| switch-b1 | ether4 | -0.229 | 3.771 | 84 | 80 |
| switch-b1 | host1 | -0.229 | 3.771 | 84 | 80 |
| switch-b1 | inter-pair | -0.229 | 3.771 | 85 | 79 |
| switch-b1 | lo | -0.229 | 3.771 | 1 | 1 |
| switch-b1 | mgmt | -0.229 | 3.771 | 193 | 142 |
| switch-b2 | ether1 | -0.229 | 3.771 | 196 | 141 |
| switch-b2 | ether2 | -0.229 | 3.771 | 16 | 19 |
| switch-b2 | ether3 | -0.229 | 3.771 | 41 | 47 |
| switch-b2 | ether4 | -0.229 | 3.771 | 45 | 41 |
| switch-b2 | host1 | -0.229 | 3.771 | 45 | 41 |
| switch-b2 | inter-pair | -0.229 | 3.771 | 41 | 47 |
| switch-b2 | mgmt | -0.229 | 3.771 | 196 | 141 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.770 | 7.770 | 60 | 57 |
| switch-a2 | ether2 | 3.770 | 7.770 | 13 | 15 |
| switch-a2 | ether3 | 3.770 | 7.770 | 45 | 46 |
| switch-a2 | ether4 | 3.770 | 7.770 | 45 | 42 |
| switch-a2 | host2 | 3.770 | 7.770 | 45 | 42 |
| switch-a2 | inter-pair | 3.770 | 7.770 | 45 | 46 |
| switch-a2 | mgmt | 3.770 | 7.770 | 60 | 55 |
| switch-b1 | ether1 | 3.771 | 7.771 | 62 | 54 |
| switch-b1 | ether2 | 3.771 | 7.771 | 12 | 12 |
| switch-b1 | ether3 | 3.771 | 7.771 | 85 | 84 |
| switch-b1 | ether4 | 3.771 | 7.771 | 83 | 81 |
| switch-b1 | host1 | 3.771 | 7.771 | 83 | 81 |
| switch-b1 | inter-pair | 3.771 | 7.771 | 85 | 84 |
| switch-b1 | mgmt | 3.771 | 7.771 | 61 | 53 |
| switch-b2 | ether1 | 3.771 | 7.771 | 60 | 54 |
| switch-b2 | ether2 | 3.771 | 7.771 | 12 | 12 |
| switch-b2 | ether3 | 3.771 | 7.771 | 46 | 45 |
| switch-b2 | ether4 | 3.771 | 7.771 | 47 | 42 |
| switch-b2 | host1 | 3.771 | 7.771 | 47 | 42 |
| switch-b2 | inter-pair | 3.771 | 7.771 | 46 | 45 |
| switch-b2 | lo | 3.771 | 7.771 | 1 | 1 |
| switch-b2 | mgmt | 3.771 | 7.771 | 61 | 55 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.770 | 28.270 | 323 | 268 |
| switch-a2 | ether2 | 7.770 | 28.270 | 38 | 3 |
| switch-a2 | ether3 | 7.770 | 28.270 | 382 | 211 |
| switch-a2 | ether4 | 7.770 | 28.270 | 211 | 383 |
| switch-a2 | bridge | 7.770 | 28.270 | 2 | 0 |
| switch-a2 | host2 | 7.770 | 28.270 | 211 | 383 |
| switch-a2 | inter-pair | 7.770 | 28.270 | 382 | 211 |
| switch-a2 | mgmt | 7.770 | 28.270 | 322 | 268 |
| switch-b1 | ether1 | 7.771 | 28.271 | 317 | 277 |
| switch-b1 | ether2 | 7.771 | 28.271 | 52 | 49 |
| switch-b1 | ether3 | 7.771 | 28.271 | 313 | 14 |
| switch-b1 | ether4 | 7.771 | 28.271 | 31 | 390 |
| switch-b1 | host1 | 7.771 | 28.271 | 31 | 390 |
| switch-b1 | inter-pair | 7.771 | 28.271 | 313 | 14 |
| switch-b1 | mgmt | 7.771 | 28.271 | 317 | 276 |
| switch-b2 | ether1 | 7.771 | 28.271 | 318 | 285 |
| switch-b2 | ether2 | 7.771 | 28.271 | 49 | 52 |
| switch-b2 | ether3 | 7.771 | 28.271 | 211 | 382 |
| switch-b2 | ether4 | 7.771 | 28.271 | 382 | 212 |
| switch-b2 | host1 | 7.771 | 28.271 | 382 | 212 |
| switch-b2 | inter-pair | 7.771 | 28.271 | 211 | 382 |
| switch-b2 | mgmt | 7.771 | 28.271 | 318 | 284 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.270 | 52.770 | 466 | 396 |
| switch-a2 | ether2 | 28.270 | 52.770 | 100 | 97 |
| switch-a2 | ether3 | 28.270 | 52.770 | 278 | 267 |
| switch-a2 | ether4 | 28.270 | 52.770 | 273 | 271 |
| switch-a2 | bridge | 28.270 | 52.770 | 4 | 0 |
| switch-a2 | host2 | 28.270 | 52.770 | 273 | 271 |
| switch-a2 | inter-pair | 28.270 | 52.770 | 278 | 267 |
| switch-a2 | lo | 28.270 | 52.770 | 1 | 1 |
| switch-a2 | mgmt | 28.270 | 52.770 | 467 | 397 |
| switch-b1 | ether1 | 28.271 | 52.771 | 465 | 391 |
| switch-b1 | ether2 | 28.271 | 52.771 | 68 | 74 |
| switch-b1 | ether3 | 28.271 | 52.771 | 525 | 506 |
| switch-b1 | ether4 | 28.271 | 52.771 | 511 | 522 |
| switch-b1 | host1 | 28.271 | 52.771 | 511 | 522 |
| switch-b1 | inter-pair | 28.271 | 52.771 | 525 | 506 |
| switch-b1 | lo | 28.271 | 52.771 | 1 | 1 |
| switch-b1 | mgmt | 28.271 | 52.771 | 467 | 393 |
| switch-b2 | ether1 | 28.271 | 52.771 | 464 | 402 |
| switch-b2 | ether2 | 28.271 | 52.771 | 74 | 68 |
| switch-b2 | ether3 | 28.271 | 52.771 | 267 | 278 |
| switch-b2 | ether4 | 28.271 | 52.771 | 281 | 264 |
| switch-b2 | host1 | 28.271 | 52.771 | 281 | 264 |
| switch-b2 | inter-pair | 28.271 | 52.771 | 267 | 278 |
| switch-b2 | lo | 28.271 | 52.771 | 1 | 1 |
| switch-b2 | mgmt | 28.271 | 52.771 | 466 | 404 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 52.770 | 56.770 | 65 | 51 |
| switch-a2 | ether2 | 52.770 | 56.770 | 10 | 15 |
| switch-a2 | ether3 | 52.770 | 56.770 | 42 | 41 |
| switch-a2 | ether4 | 52.770 | 56.770 | 41 | 42 |
| switch-a2 | host2 | 52.770 | 56.770 | 41 | 42 |
| switch-a2 | inter-pair | 52.770 | 56.770 | 42 | 41 |
| switch-a2 | mgmt | 52.770 | 56.770 | 65 | 51 |
| switch-b1 | ether1 | 52.771 | 56.771 | 66 | 54 |
| switch-b1 | ether2 | 52.771 | 56.771 | 14 | 10 |
| switch-b1 | ether3 | 52.771 | 56.771 | 81 | 83 |
| switch-b1 | ether4 | 52.771 | 56.771 | 82 | 81 |
| switch-b1 | host1 | 52.771 | 56.771 | 82 | 81 |
| switch-b1 | inter-pair | 52.771 | 56.771 | 81 | 83 |
| switch-b1 | mgmt | 52.771 | 56.771 | 66 | 54 |
| switch-b2 | ether1 | 52.771 | 56.771 | 63 | 50 |
| switch-b2 | ether2 | 52.771 | 56.771 | 10 | 14 |
| switch-b2 | ether3 | 52.771 | 56.771 | 41 | 42 |
| switch-b2 | ether4 | 52.771 | 56.771 | 41 | 42 |
| switch-b2 | host1 | 52.771 | 56.771 | 41 | 42 |
| switch-b2 | inter-pair | 52.771 | 56.771 | 41 | 42 |
| switch-b2 | mgmt | 52.771 | 56.771 | 63 | 50 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 287 samples, 0 unreachable, longest interval 0.200435 s.
- host2 · 287 samples, 0 unreachable, longest interval 0.200636 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.028 | 3.774 | 76 | 80 |
| host1 | eth2 | -0.028 | 3.774 | 39 | 43 |
| host2 | eth1 | -0.028 | 3.775 | 75 | 81 |
| host2 | eth2 | -0.028 | 3.775 | 39 | 44 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.774 | 7.977 | 87 | 90 |
| host1 | eth2 | 3.774 | 7.977 | 45 | 50 |
| host2 | eth1 | 3.775 | 7.977 | 87 | 91 |
| host2 | eth2 | 3.775 | 7.977 | 45 | 48 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.977 | 28.386 | 415 | 42 |
| host1 | eth2 | 7.977 | 28.386 | 216 | 394 |
| host2 | eth1 | 7.977 | 28.386 | 29 | 331 |
| host2 | eth2 | 7.977 | 28.386 | 393 | 217 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.386 | 52.997 | 498 | 499 |
| host1 | eth2 | 28.386 | 52.997 | 261 | 269 |
| host2 | eth1 | 28.386 | 52.998 | 496 | 501 |
| host2 | eth2 | 28.386 | 52.998 | 262 | 267 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 52.997 | 56.999 | 80 | 83 |
| host1 | eth2 | 52.997 | 56.999 | 41 | 42 |
| host2 | eth1 | 52.998 | 57.000 | 80 | 86 |
| host2 | eth2 | 52.998 | 57.000 | 41 | 42 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.605157 to 58.575 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.411 | test | freeze-a-primary started in lab two-pair |
| -0.675 | state | lab state before the test, try 1: pass |
| -0.646 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.605 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.578 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.547 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.543 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.230 | state | check before the steps: pass |
| -0.230 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.230 | state | All four switches run with spanning tree off. pass |
| -0.230 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.230 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| -0.230 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.230 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.230 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.230 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.230 | state | watching host bonds on host1, host2 |
| -0.230 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.229 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.229 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.228 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:69:f9:03 |
| -0.228 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:69:f9:03 |
| -0.228 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:08:03 |
| -0.228 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c1:08:03 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.061 | capture | started at host1:via-secondaries |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at host2:eth1 |
| -0.061 | capture | started at host2:eth2 |
| -0.061 | capture | started at switch-a1:eth1 |
| -0.061 | capture | started at switch-a1:eth2 |
| -0.061 | capture | started at switch-a2:eth1 |
| -0.061 | capture | started at switch-a2:eth2 |
| -0.061 | capture | started at switch-b1:eth1 |
| -0.061 | capture | started at switch-b1:eth2 |
| -0.061 | capture | started at switch-b2:eth1 |
| -0.061 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.951 | quiet window | clean |
| 3.952 | step | Baseline |
| 7.998 | state | Baseline pass |
| 7.998 | step | Pause the MLAG primary of pair A |
| 8.340 | guest pause | switch-a1: requesting a guest pause |
| 8.391 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.416 | host1-to-host2 | 194 pings lost at one ping every 100 ms, traffic stopped for 20.072 to 20.28 s, request absent at destination; lost requests seen at host1:eth1 194 of 194, host1:eth2 0 of 194, host2:eth1 162 of 194, host2:eth2 0 of 194, switch-a1:eth2 162 of 194, switch-a2:eth2 0 of 194, switch-b1:eth2 162 of 194, switch-b2:eth2 0 of 194 |
| 8.424 | host2-to-host1 | 194 pings lost at one ping every 100 ms, traffic stopped for 20.072 to 20.28 s, reply absent at source; lost requests seen at host1:eth1 17 of 194, host1:eth2 177 of 194, host2:eth1 17 of 194, host2:eth2 177 of 194, switch-a1:eth2 17 of 194, switch-a2:eth2 177 of 194, switch-b1:eth2 17 of 194, switch-b2:eth2 177 of 194; lost replies seen at host1:eth1 194 of 194, host1:eth2 0 of 194, host2:eth1 162 of 194, host2:eth2 0 of 194, switch-a1:eth2 162 of 194, switch-a2:eth2 0 of 194, switch-b1:eth2 162 of 194, switch-b2:eth2 0 of 194 |
| 10.178 | host2 eth1 | eligible yes → no; between 9.977 and 10.242 s |
| 13.379 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:c1:08:03 → 00:00:00:00:00:00; between 13.179 and 13.434 s |
| 23.175 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 23.175 | switch-a2 log | bridge,warning "bridge" peer link down |
| 23.270 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.391 | step | Resume the same guest |
| 28.402 | guest pause | switch-a1: requesting guest resumption |
| 28.408 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.408 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.467 | guest pause | switch-a1: QEMU reported the guest running |
| 28.586 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:c1:08:03; between 28.386 and 28.641 s |
| 29.177 | switch-a2 log | bridge,warning "bridge" peer link down |
| 30.237 | recovery | lab state after switch-a1 resumed: error |
| 30.270 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 37.036 | recovery | lab state after switch-a1 resumed: pass |
| 37.082 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.082 | step | Verify the original paths |
| 57.083 | state | MLAG-state sampling stopped |
| 57.083 | state | host-bond sampling stopped |
| 57.083 | steps | last step ended |
| 57.990 | state | check after the steps: pass |
| 57.990 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.990 | state | All four switches run with spanning tree off. pass |
| 57.990 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.990 | state | The inter-pair bond has min-links=0 on all four switches. pass |
| 57.990 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.990 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.990 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.991 | streams | measurement ended; captures wait for final replies |
| 58.509 | stopped | captures and streams stopped |
| 58.547 | switch-a1 log | script,info networka freeze-a-primary end |
| 58.575 | switch-a2 log | script,info networka freeze-a-primary end |
| 58.604 | switch-b1 log | script,info networka freeze-a-primary end |
| 58.641 | switch-b2 log | script,info networka freeze-a-primary end |
| 58.642 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
