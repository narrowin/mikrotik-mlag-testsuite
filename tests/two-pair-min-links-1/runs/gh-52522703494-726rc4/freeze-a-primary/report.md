# FAIL — freeze-a-primary

Stop switch-a1 from processing frames for 20 seconds without a reboot announcement or a carrier change. Measure the streams through that peer and the independent path through the MLAG secondaries before, during and after the pause.

- Step Pause the MLAG primary of pair A is fail.
- Step Resume the same guest is fail.

## Guest pauses

**Pause the MLAG primary of pair A** · switch-a1 · pass

- QEMU held the guest paused for 20.020 s with carrier on all 3 data cables.
- The TAP interfaces counted 2 packets toward the paused guest and zero from it. They counted 786 packets from the guest after it resumed.
- QEMU reported no reset. RouterOS uptime read 59 s before the pause and 68 s after resume.
- All lab state checks passed 9.003 s after the resume action started.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Pause the MLAG primary of pair A | host1:bond0 → host2:bond0 | 5 s | 193 at one ping every 100 ms | 19.968 to 20.176 s | fail |
| Pause the MLAG primary of pair A | host2:bond0 → host1:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.279 s | fail |
| Pause the MLAG primary of pair A | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Resume the same guest | host2:bond0 → host1:bond0 | 5 s | 194 at one ping every 100 ms | 20.072 to 20.279 s | fail |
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
- host1-to-host2 requests at host1:eth1 · 40 of 40 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 requests at host2:eth1 · 40 of 40 delivered pings.
- host1-to-host2 replies at host1:eth1 · 40 of 40 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 40 of 40 delivered pings.
- host1-to-host2 replies at host2:eth1 · 40 of 40 delivered pings.
- host2-to-host1 requests at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at host1:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 40 of 40 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 40 of 40 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 261 frames (127 from 52:54:00:52:08:01, 134 from 52:54:00:be:3e:01), most in 10 s: 88, from 28.0024 s (Pause the MLAG primary of pair A), most in 1 s: 31 · pass.
- switch-a2:eth1 · 261 frames (127 from 52:54:00:52:08:01, 134 from 52:54:00:be:3e:01), most in 10 s: 88, from 28.0024 s (Pause the MLAG primary of pair A), most in 1 s: 31 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 290 frames (145 from 52:54:00:b3:81:01, 145 from 52:54:00:fe:6a:01), most in 10 s: 66, from 19.074 s (Pause the MLAG primary of pair A), most in 1 s: 20 · pass.
- switch-b2:eth1 · 290 frames (145 from 52:54:00:b3:81:01, 145 from 52:54:00:fe:6a:01), most in 10 s: 66, from 19.074 s (Pause the MLAG primary of pair A), most in 1 s: 20 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a2 · 116 samples, 0 unreachable, longest interval 0.50015 s.
- switch-b1 · 116 samples, 0 unreachable, longest interval 0.500275 s.
- switch-b2 · 116 samples, 0 unreachable, longest interval 0.500365 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | -0.181 | 3.819 | 203 | 166 |
| switch-a2 | ether2 | -0.181 | 3.819 | 47 | 63 |
| switch-a2 | ether3 | -0.181 | 3.819 | 52 | 52 |
| switch-a2 | ether4 | -0.181 | 3.819 | 56 | 50 |
| switch-a2 | host2 | -0.181 | 3.819 | 56 | 50 |
| switch-a2 | inter-pair | -0.181 | 3.819 | 52 | 52 |
| switch-a2 | lo | -0.181 | 3.819 | 1 | 1 |
| switch-a2 | mgmt | -0.181 | 3.819 | 205 | 160 |
| switch-b1 | ether1 | -0.182 | 3.819 | 214 | 163 |
| switch-b1 | ether2 | -0.182 | 3.819 | 36 | 29 |
| switch-b1 | ether3 | -0.182 | 3.819 | 94 | 90 |
| switch-b1 | ether4 | -0.182 | 3.819 | 95 | 87 |
| switch-b1 | host1 | -0.182 | 3.819 | 95 | 87 |
| switch-b1 | inter-pair | -0.182 | 3.819 | 94 | 90 |
| switch-b1 | lo | -0.182 | 3.819 | 1 | 1 |
| switch-b1 | mgmt | -0.182 | 3.819 | 216 | 161 |
| switch-b2 | ether1 | -0.180 | 3.820 | 217 | 164 |
| switch-b2 | ether2 | -0.180 | 3.820 | 29 | 36 |
| switch-b2 | ether3 | -0.180 | 3.820 | 49 | 49 |
| switch-b2 | ether4 | -0.180 | 3.820 | 54 | 47 |
| switch-b2 | host1 | -0.180 | 3.820 | 54 | 47 |
| switch-b2 | inter-pair | -0.180 | 3.820 | 49 | 49 |
| switch-b2 | lo | -0.180 | 3.820 | 1 | 1 |
| switch-b2 | mgmt | -0.180 | 3.820 | 219 | 162 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 3.819 | 7.819 | 62 | 56 |
| switch-a2 | ether2 | 3.819 | 7.819 | 10 | 13 |
| switch-a2 | ether3 | 3.819 | 7.819 | 43 | 43 |
| switch-a2 | ether4 | 3.819 | 7.819 | 42 | 42 |
| switch-a2 | host2 | 3.819 | 7.819 | 42 | 42 |
| switch-a2 | inter-pair | 3.819 | 7.819 | 43 | 43 |
| switch-a2 | mgmt | 3.819 | 7.819 | 62 | 55 |
| switch-b1 | ether1 | 3.819 | 7.818 | 58 | 53 |
| switch-b1 | ether2 | 3.819 | 7.818 | 13 | 10 |
| switch-b1 | ether3 | 3.819 | 7.818 | 84 | 83 |
| switch-b1 | ether4 | 3.819 | 7.818 | 82 | 83 |
| switch-b1 | host1 | 3.819 | 7.818 | 82 | 83 |
| switch-b1 | inter-pair | 3.819 | 7.818 | 84 | 83 |
| switch-b1 | mgmt | 3.819 | 7.818 | 58 | 53 |
| switch-b2 | ether1 | 3.820 | 7.820 | 46 | 41 |
| switch-b2 | ether2 | 3.820 | 7.820 | 8 | 9 |
| switch-b2 | ether3 | 3.820 | 7.820 | 32 | 32 |
| switch-b2 | ether4 | 3.820 | 7.820 | 31 | 31 |
| switch-b2 | host1 | 3.820 | 7.820 | 42 | 42 |
| switch-b2 | inter-pair | 3.820 | 7.820 | 43 | 43 |
| switch-b2 | mgmt | 3.820 | 7.820 | 62 | 56 |

**Pause the MLAG primary of pair A**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 7.819 | 28.319 | 315 | 261 |
| switch-a2 | ether2 | 7.819 | 28.319 | 39 | 2 |
| switch-a2 | ether3 | 7.819 | 28.319 | 374 | 210 |
| switch-a2 | ether4 | 7.819 | 28.319 | 215 | 372 |
| switch-a2 | bridge | 7.819 | 28.319 | 2 | 0 |
| switch-a2 | host2 | 7.819 | 28.319 | 218 | 376 |
| switch-a2 | inter-pair | 7.819 | 28.319 | 378 | 212 |
| switch-a2 | lo | 7.819 | 28.319 | 1 | 1 |
| switch-a2 | mgmt | 7.819 | 28.319 | 317 | 263 |
| switch-b1 | ether1 | 7.818 | 28.318 | 317 | 277 |
| switch-b1 | ether2 | 7.818 | 28.318 | 54 | 52 |
| switch-b1 | ether3 | 7.818 | 28.318 | 311 | 10 |
| switch-b1 | ether4 | 7.818 | 28.318 | 33 | 378 |
| switch-b1 | host1 | 7.818 | 28.318 | 33 | 378 |
| switch-b1 | inter-pair | 7.818 | 28.318 | 311 | 10 |
| switch-b1 | lo | 7.818 | 28.318 | 1 | 1 |
| switch-b1 | mgmt | 7.818 | 28.318 | 319 | 278 |
| switch-b2 | ether1 | 7.820 | 28.320 | 331 | 296 |
| switch-b2 | ether2 | 7.820 | 28.320 | 54 | 58 |
| switch-b2 | ether3 | 7.820 | 28.320 | 221 | 385 |
| switch-b2 | ether4 | 7.820 | 28.320 | 385 | 223 |
| switch-b2 | host1 | 7.820 | 28.320 | 374 | 212 |
| switch-b2 | inter-pair | 7.820 | 28.320 | 210 | 374 |
| switch-b2 | mgmt | 7.820 | 28.320 | 317 | 280 |

**Resume the same guest**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 28.319 | 53.319 | 477 | 394 |
| switch-a2 | ether2 | 28.319 | 53.319 | 70 | 102 |
| switch-a2 | ether3 | 28.319 | 53.319 | 272 | 267 |
| switch-a2 | ether4 | 28.319 | 53.319 | 272 | 274 |
| switch-a2 | bridge | 28.319 | 53.319 | 4 | 0 |
| switch-a2 | host2 | 28.319 | 53.319 | 269 | 270 |
| switch-a2 | inter-pair | 28.319 | 53.319 | 268 | 265 |
| switch-a2 | mgmt | 28.319 | 53.319 | 477 | 394 |
| switch-b1 | ether1 | 28.318 | 53.318 | 474 | 391 |
| switch-b1 | ether2 | 28.318 | 53.318 | 69 | 71 |
| switch-b1 | ether3 | 28.318 | 53.318 | 531 | 524 |
| switch-b1 | ether4 | 28.318 | 53.318 | 522 | 533 |
| switch-b1 | host1 | 28.318 | 53.318 | 522 | 533 |
| switch-b1 | inter-pair | 28.318 | 53.318 | 531 | 524 |
| switch-b1 | mgmt | 28.318 | 53.318 | 474 | 391 |
| switch-b2 | ether1 | 28.320 | 53.320 | 477 | 415 |
| switch-b2 | ether2 | 28.320 | 53.320 | 71 | 69 |
| switch-b2 | ether3 | 28.320 | 53.320 | 267 | 272 |
| switch-b2 | ether4 | 28.320 | 53.320 | 275 | 264 |
| switch-b2 | host1 | 28.320 | 53.320 | 275 | 264 |
| switch-b2 | inter-pair | 28.320 | 53.320 | 267 | 272 |
| switch-b2 | lo | 28.320 | 53.320 | 1 | 1 |
| switch-b2 | mgmt | 28.320 | 53.320 | 477 | 417 |

**Verify the original paths**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a2 | ether1 | 53.319 | 57.319 | 68 | 55 |
| switch-a2 | ether2 | 53.319 | 57.319 | 9 | 10 |
| switch-a2 | ether3 | 53.319 | 57.319 | 42 | 43 |
| switch-a2 | ether4 | 53.319 | 57.319 | 43 | 43 |
| switch-a2 | host2 | 53.319 | 57.319 | 43 | 43 |
| switch-a2 | inter-pair | 53.319 | 57.319 | 42 | 43 |
| switch-a2 | mgmt | 53.319 | 57.319 | 68 | 55 |
| switch-b1 | ether1 | 53.318 | 57.318 | 65 | 51 |
| switch-b1 | ether2 | 53.318 | 57.318 | 11 | 10 |
| switch-b1 | ether3 | 53.318 | 57.318 | 82 | 80 |
| switch-b1 | ether4 | 53.318 | 57.318 | 81 | 82 |
| switch-b1 | host1 | 53.318 | 57.318 | 81 | 82 |
| switch-b1 | inter-pair | 53.318 | 57.318 | 82 | 80 |
| switch-b1 | mgmt | 53.318 | 57.318 | 65 | 51 |
| switch-b2 | ether1 | 53.320 | 57.320 | 65 | 55 |
| switch-b2 | ether2 | 53.320 | 57.320 | 10 | 11 |
| switch-b2 | ether3 | 53.320 | 57.320 | 43 | 42 |
| switch-b2 | ether4 | 53.320 | 57.320 | 43 | 43 |
| switch-b2 | host1 | 53.320 | 57.320 | 43 | 43 |
| switch-b2 | inter-pair | 53.320 | 57.320 | 43 | 42 |
| switch-b2 | mgmt | 53.320 | 57.320 | 65 | 55 |

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 289 samples, 0 unreachable, longest interval 0.200695 s.
- host2 · 289 samples, 0 unreachable, longest interval 0.200631 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.181 | 3.821 | 80 | 80 |
| host1 | eth2 | -0.181 | 3.821 | 42 | 47 |
| host2 | eth1 | -0.180 | 3.822 | 80 | 80 |
| host2 | eth2 | -0.180 | 3.822 | 42 | 45 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.821 | 7.823 | 81 | 80 |
| host1 | eth2 | 3.821 | 7.823 | 41 | 41 |
| host2 | eth1 | 3.822 | 7.823 | 80 | 81 |
| host2 | eth2 | 3.822 | 7.823 | 41 | 41 |

**Pause the MLAG primary of pair A**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.823 | 28.233 | 388 | 34 |
| host1 | eth2 | 7.823 | 28.233 | 217 | 384 |
| host2 | eth1 | 7.823 | 28.232 | 46 | 11 |
| host2 | eth2 | 7.823 | 28.232 | 381 | 220 |

**Resume the same guest**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 28.233 | 53.444 | 536 | 535 |
| host1 | eth2 | 28.233 | 53.444 | 266 | 273 |
| host2 | eth1 | 28.232 | 53.444 | 502 | 842 |
| host2 | eth2 | 28.232 | 53.444 | 272 | 275 |

**Verify the original paths**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 53.444 | 57.445 | 82 | 80 |
| host1 | eth2 | 53.444 | 57.445 | 42 | 42 |
| host2 | eth1 | 53.444 | 57.445 | 80 | 80 |
| host2 | eth2 | 53.444 | 57.445 | 42 | 41 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a2 -0.595737 to 59.0475 s | must\_not peer rebooted | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.418 | test | freeze-a-primary started in lab two-pair-min-links-1 |
| -0.652 | state | lab state before the test, try 1: pass |
| -0.629 | switch-a1 log | script,info networka freeze-a-primary start |
| -0.596 | switch-a2 log | script,info networka freeze-a-primary start |
| -0.572 | switch-b1 log | script,info networka freeze-a-primary start |
| -0.539 | switch-b2 log | script,info networka freeze-a-primary start |
| -0.538 | switch log | marker 'networka freeze-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.182 | state | check before the steps: pass |
| -0.182 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.182 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.182 | state | All four switches run with spanning tree off. pass |
| -0.182 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.182 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.182 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.182 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.182 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.182 | state | watching MLAG state on switch-a2, switch-b1, switch-b2 |
| -0.182 | state | watching host bonds on host1, host2 |
| -0.182 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.181 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.181 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b3:81:03 |
| -0.181 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:b3:81:03 |
| -0.180 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.180 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:52:08:03 |
| -0.180 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:52:08:03 |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host1:eth2 |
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
| -0.007 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.960 | quiet window | clean |
| 3.960 | step | Baseline |
| 8.006 | state | Baseline pass |
| 8.006 | step | Pause the MLAG primary of pair A |
| 8.339 | guest pause | switch-a1: requesting a guest pause |
| 8.391 | guest pause | switch-a1: QEMU reported the guest paused |
| 8.413 | host2-to-host1 | 194 pings lost at one ping every 100 ms, traffic stopped for 20.072 to 20.279 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 28 of 194, host1:eth2 165 of 194, host2:eth1 28 of 194, host2:eth2 166 of 194, switch-a1:eth2 29 of 194, switch-a2:eth2 165 of 194, switch-b1:eth2 29 of 194, switch-b2:eth2 165 of 194; lost replies seen at host1:eth1 193 of 194, host1:eth2 0 of 194, host2:eth1 166 of 194, host2:eth2 0 of 194, switch-a1:eth2 166 of 194, switch-a2:eth2 0 of 194, switch-b1:eth2 166 of 194, switch-b2:eth2 0 of 194 |
| 8.421 | host1-to-host2 | 193 pings lost at one ping every 100 ms, traffic stopped for 19.968 to 20.176 s, request absent at destination; lost requests seen at host1:eth1 193 of 193, host1:eth2 0 of 193, host2:eth1 161 of 193, host2:eth2 0 of 193, switch-a1:eth2 161 of 193, switch-a2:eth2 0 of 193, switch-b1:eth2 161 of 193, switch-b2:eth2 0 of 193 |
| 11.225 | host2 eth1 | eligible yes → no; between 11.024 and 11.274 s |
| 14.426 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:52:08:03 → 00:00:00:00:00:00; between 14.226 and 14.491 s |
| 22.003 | switch-a2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.003 | switch-a2 log | bridge,warning "bridge" peer link down |
| 22.319 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.003 | switch-a2 log | bridge,warning "bridge" peer link down |
| 28.391 | step | Resume the same guest |
| 28.401 | guest pause | switch-a1: requesting guest resumption |
| 28.407 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 28.407 | switch-a1 log | bridge,warning "bridge" peer link down |
| 28.460 | guest pause | switch-a1: QEMU reported the guest running |
| 28.633 | host2 eth1 | aggregator 2 → 1, eligible no → yes, partner system 00:00:00:00:00:00 → 52:54:00:52:08:03; between 28.432 and 28.678 s |
| 29.819 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 30.477 | recovery | lab state after switch-a1 resumed: fail |
| 37.403 | recovery | lab state after switch-a1 resumed: pass |
| 37.448 | guest pause | switch-a1: read the recovered guest's uptime and interface counters |
| 53.448 | step | Verify the original paths |
| 57.449 | state | MLAG-state sampling stopped |
| 57.510 | state | host-bond sampling stopped |
| 57.510 | steps | last step ended |
| 58.452 | state | check after the steps: pass |
| 58.452 | state | All four switches run RouterOS 7.26rc4. pass |
| 58.452 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 58.452 | state | All four switches run with spanning tree off. pass |
| 58.452 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 58.452 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 58.452 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 58.452 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 58.452 | state | Both cables of every host are eligible in its LACP bond. pass |
| 58.452 | streams | measurement ended; captures wait for final replies |
| 58.969 | stopped | captures and streams stopped |
| 59.002 | switch-a1 log | script,info networka freeze-a-primary end |
| 59.047 | switch-a2 log | script,info networka freeze-a-primary end |
| 59.085 | switch-b1 log | script,info networka freeze-a-primary end |
| 59.124 | switch-b2 log | script,info networka freeze-a-primary end |
| 59.130 | switch log | marker 'networka freeze-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
