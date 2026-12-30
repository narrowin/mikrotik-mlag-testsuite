# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.273 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 242 at one ping every 100 ms | 25.064 to 25.272 s | fail |
| Inter-pair member loses frames in both directions | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host2:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair impairment cleared | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair bond recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Baseline state** · pass
- The inter-pair bond member between switch-a1 and switch-b1 has carrier at both ends. · pass

**Inter-pair member loses frames in both directions state** · pass
- The inter-pair bond member between switch-a1 and switch-b1 has carrier at both ends. · pass
- Both MLAG pairs remain connected and the surviving inter-pair bond member is in use at both ends. · pass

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

## Path check · Inter-pair bond recovery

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
- switch-a1:eth1 · 270 frames (135 from 52:54:00:91:75:01, 135 from 52:54:00:b8:69:01), most in 10 s: 52, from 18.5859 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.
- switch-a2:eth1 · 270 frames (135 from 52:54:00:91:75:01, 135 from 52:54:00:b8:69:01), most in 10 s: 52, from 18.5859 s (Inter-pair member loses frames in both directions), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 266 frames (133 from 52:54:00:39:31:01, 133 from 52:54:00:44:eb:01), most in 10 s: 54, from 13.8778 s (Inter-pair member loses frames in both directions), most in 1 s: 11 · pass.
- switch-b2:eth1 · 266 frames (133 from 52:54:00:39:31:01, 133 from 52:54:00:44:eb:01), most in 10 s: 54, from 13.8778 s (Inter-pair member loses frames in both directions), most in 1 s: 11 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 57 samples, 0 unreachable, longest interval 1.00332 s.
- switch-a2 · 57 samples, 0 unreachable, longest interval 1.00032 s.
- switch-b1 · 57 samples, 0 unreachable, longest interval 1.00038 s.
- switch-b2 · 57 samples, 0 unreachable, longest interval 1.00044 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.152 | 3.849 | 56 | 49 |
| switch-a1 | ether2 | -0.152 | 3.849 | 10 | 10 |
| switch-a1 | ether3 | -0.152 | 3.849 | 80 | 80 |
| switch-a1 | ether4 | -0.152 | 3.849 | 80 | 80 |
| switch-a1 | host2 | -0.152 | 3.849 | 80 | 80 |
| switch-a1 | inter-pair | -0.152 | 3.849 | 80 | 80 |
| switch-a1 | mgmt | -0.152 | 3.849 | 56 | 49 |
| switch-a2 | ether1 | -0.151 | 3.849 | 52 | 45 |
| switch-a2 | ether2 | -0.151 | 3.849 | 10 | 10 |
| switch-a2 | ether3 | -0.151 | 3.849 | 38 | 39 |
| switch-a2 | ether4 | -0.151 | 3.849 | 38 | 39 |
| switch-a2 | host2 | -0.151 | 3.849 | 38 | 39 |
| switch-a2 | inter-pair | -0.151 | 3.849 | 38 | 39 |
| switch-a2 | mgmt | -0.151 | 3.849 | 52 | 45 |
| switch-b1 | ether1 | -0.151 | 3.850 | 126 | 92 |
| switch-b1 | ether2 | -0.151 | 3.850 | 8 | 8 |
| switch-b1 | ether3 | -0.151 | 3.850 | 64 | 64 |
| switch-b1 | ether4 | -0.151 | 3.850 | 64 | 64 |
| switch-b1 | host1 | -0.151 | 3.850 | 64 | 64 |
| switch-b1 | inter-pair | -0.151 | 3.850 | 64 | 64 |
| switch-b1 | mgmt | -0.151 | 3.850 | 126 | 92 |
| switch-b2 | ether1 | -0.150 | 3.850 | 122 | 88 |
| switch-b2 | ether2 | -0.150 | 3.850 | 8 | 8 |
| switch-b2 | ether3 | -0.150 | 3.850 | 34 | 34 |
| switch-b2 | ether4 | -0.150 | 3.850 | 34 | 34 |
| switch-b2 | host1 | -0.150 | 3.850 | 34 | 34 |
| switch-b2 | inter-pair | -0.150 | 3.850 | 34 | 34 |
| switch-b2 | mgmt | -0.150 | 3.850 | 122 | 88 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.849 | 7.849 | 31 | 27 |
| switch-a1 | ether2 | 3.849 | 7.849 | 10 | 10 |
| switch-a1 | ether3 | 3.849 | 7.849 | 79 | 79 |
| switch-a1 | ether4 | 3.849 | 7.849 | 79 | 80 |
| switch-a1 | host2 | 3.849 | 7.849 | 79 | 80 |
| switch-a1 | inter-pair | 3.849 | 7.849 | 79 | 79 |
| switch-a1 | mgmt | 3.849 | 7.849 | 33 | 27 |
| switch-a2 | ether1 | 3.849 | 7.849 | 32 | 27 |
| switch-a2 | ether2 | 3.849 | 7.849 | 10 | 10 |
| switch-a2 | ether3 | 3.849 | 7.849 | 43 | 43 |
| switch-a2 | ether4 | 3.849 | 7.849 | 43 | 43 |
| switch-a2 | host2 | 3.849 | 7.849 | 43 | 43 |
| switch-a2 | inter-pair | 3.849 | 7.849 | 43 | 43 |
| switch-a2 | mgmt | 3.849 | 7.849 | 32 | 27 |
| switch-b1 | ether1 | 3.850 | 7.850 | 29 | 27 |
| switch-b1 | ether2 | 3.850 | 7.850 | 10 | 10 |
| switch-b1 | ether3 | 3.850 | 7.850 | 80 | 80 |
| switch-b1 | ether4 | 3.850 | 7.850 | 81 | 81 |
| switch-b1 | host1 | 3.850 | 7.850 | 81 | 81 |
| switch-b1 | inter-pair | 3.850 | 7.850 | 80 | 80 |
| switch-b1 | mgmt | 3.850 | 7.850 | 29 | 27 |
| switch-b2 | ether1 | 3.850 | 7.850 | 31 | 30 |
| switch-b2 | ether2 | 3.850 | 7.850 | 10 | 10 |
| switch-b2 | ether3 | 3.850 | 7.850 | 42 | 43 |
| switch-b2 | ether4 | 3.850 | 7.850 | 43 | 43 |
| switch-b2 | host1 | 3.850 | 7.850 | 43 | 43 |
| switch-b2 | inter-pair | 3.850 | 7.850 | 42 | 43 |
| switch-b2 | mgmt | 3.850 | 7.850 | 31 | 30 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.849 | 32.849 | 197 | 177 |
| switch-a1 | ether2 | 7.849 | 32.849 | 64 | 67 |
| switch-a1 | ether3 | 7.849 | 32.849 | 221 | 4 |
| switch-a1 | ether4 | 7.849 | 32.849 | 32 | 267 |
| switch-a1 | host2 | 7.849 | 32.849 | 32 | 267 |
| switch-a1 | inter-pair | 7.849 | 32.849 | 221 | 4 |
| switch-a1 | lo | 7.849 | 32.849 | 1 | 1 |
| switch-a1 | mgmt | 7.849 | 32.849 | 197 | 179 |
| switch-a2 | ether1 | 7.849 | 32.849 | 204 | 177 |
| switch-a2 | ether2 | 7.849 | 32.849 | 67 | 64 |
| switch-a2 | ether3 | 7.849 | 32.849 | 268 | 268 |
| switch-a2 | ether4 | 7.849 | 32.849 | 272 | 264 |
| switch-a2 | host2 | 7.849 | 32.849 | 272 | 264 |
| switch-a2 | inter-pair | 7.849 | 32.849 | 268 | 268 |
| switch-a2 | lo | 7.849 | 32.849 | 1 | 1 |
| switch-a2 | mgmt | 7.849 | 32.849 | 206 | 179 |
| switch-b1 | ether1 | 7.850 | 32.850 | 195 | 180 |
| switch-b1 | ether2 | 7.850 | 32.850 | 64 | 66 |
| switch-b1 | ether3 | 7.850 | 32.850 | 231 | 20 |
| switch-b1 | ether4 | 7.850 | 32.850 | 46 | 276 |
| switch-b1 | host1 | 7.850 | 32.850 | 46 | 276 |
| switch-b1 | inter-pair | 7.850 | 32.850 | 231 | 20 |
| switch-b1 | lo | 7.850 | 32.850 | 1 | 1 |
| switch-b1 | mgmt | 7.850 | 32.850 | 197 | 182 |
| switch-b2 | ether1 | 7.850 | 32.850 | 207 | 184 |
| switch-b2 | ether2 | 7.850 | 32.850 | 66 | 64 |
| switch-b2 | ether3 | 7.850 | 32.850 | 268 | 267 |
| switch-b2 | ether4 | 7.850 | 32.850 | 271 | 264 |
| switch-b2 | host1 | 7.850 | 32.850 | 271 | 264 |
| switch-b2 | inter-pair | 7.850 | 32.850 | 268 | 267 |
| switch-b2 | lo | 7.850 | 32.850 | 1 | 1 |
| switch-b2 | mgmt | 7.850 | 32.850 | 209 | 186 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.849 | 51.849 | 946 | 762 |
| switch-a1 | ether2 | 32.849 | 51.849 | 52 | 52 |
| switch-a1 | ether3 | 32.849 | 51.849 | 373 | 369 |
| switch-a1 | ether4 | 32.849 | 51.849 | 384 | 380 |
| switch-a1 | host2 | 32.849 | 51.849 | 384 | 380 |
| switch-a1 | inter-pair | 32.849 | 51.849 | 373 | 369 |
| switch-a1 | lo | 32.849 | 51.849 | 1 | 1 |
| switch-a1 | mgmt | 32.849 | 51.849 | 948 | 764 |
| switch-a2 | ether1 | 32.849 | 51.849 | 928 | 771 |
| switch-a2 | ether2 | 32.849 | 51.849 | 52 | 52 |
| switch-a2 | ether3 | 32.849 | 51.849 | 205 | 205 |
| switch-a2 | ether4 | 32.849 | 51.849 | 209 | 201 |
| switch-a2 | host2 | 32.849 | 51.849 | 209 | 201 |
| switch-a2 | inter-pair | 32.849 | 51.849 | 205 | 205 |
| switch-a2 | lo | 32.849 | 51.849 | 1 | 1 |
| switch-a2 | mgmt | 32.849 | 51.849 | 930 | 773 |
| switch-b1 | ether1 | 32.850 | 51.850 | 934 | 769 |
| switch-b1 | ether2 | 32.850 | 51.850 | 53 | 53 |
| switch-b1 | ether3 | 32.850 | 51.850 | 364 | 353 |
| switch-b1 | ether4 | 32.850 | 51.850 | 370 | 372 |
| switch-b1 | host1 | 32.850 | 51.850 | 370 | 372 |
| switch-b1 | inter-pair | 32.850 | 51.850 | 364 | 353 |
| switch-b1 | lo | 32.850 | 51.850 | 1 | 1 |
| switch-b1 | mgmt | 32.850 | 51.850 | 936 | 771 |
| switch-b2 | ether1 | 32.850 | 51.850 | 927 | 776 |
| switch-b2 | ether2 | 32.850 | 51.850 | 53 | 53 |
| switch-b2 | ether3 | 32.850 | 51.850 | 206 | 205 |
| switch-b2 | ether4 | 32.850 | 51.850 | 210 | 201 |
| switch-b2 | host1 | 32.850 | 51.850 | 210 | 201 |
| switch-b2 | inter-pair | 32.850 | 51.850 | 206 | 205 |
| switch-b2 | lo | 32.850 | 51.850 | 1 | 1 |
| switch-b2 | mgmt | 32.850 | 51.850 | 929 | 778 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 51.849 | 55.849 | 32 | 31 |
| switch-a1 | ether2 | 51.849 | 55.849 | 8 | 8 |
| switch-a1 | ether3 | 51.849 | 55.849 | 82 | 82 |
| switch-a1 | ether4 | 51.849 | 55.849 | 82 | 82 |
| switch-a1 | host2 | 51.849 | 55.849 | 82 | 82 |
| switch-a1 | inter-pair | 51.849 | 55.849 | 82 | 82 |
| switch-a1 | mgmt | 51.849 | 55.849 | 32 | 31 |
| switch-a2 | ether1 | 51.849 | 55.849 | 31 | 27 |
| switch-a2 | ether2 | 51.849 | 55.849 | 8 | 8 |
| switch-a2 | ether3 | 51.849 | 55.849 | 42 | 41 |
| switch-a2 | ether4 | 51.849 | 55.849 | 42 | 42 |
| switch-a2 | host2 | 51.849 | 55.849 | 42 | 42 |
| switch-a2 | inter-pair | 51.849 | 55.849 | 42 | 41 |
| switch-a2 | mgmt | 51.849 | 55.849 | 31 | 27 |
| switch-b1 | ether1 | 51.850 | 55.850 | 32 | 28 |
| switch-b1 | ether2 | 51.850 | 55.850 | 10 | 10 |
| switch-b1 | ether3 | 51.850 | 55.850 | 81 | 81 |
| switch-b1 | ether4 | 51.850 | 55.850 | 80 | 81 |
| switch-b1 | host1 | 51.850 | 55.850 | 80 | 81 |
| switch-b1 | inter-pair | 51.850 | 55.850 | 81 | 81 |
| switch-b1 | mgmt | 51.850 | 55.850 | 32 | 28 |
| switch-b2 | ether1 | 51.850 | 55.850 | 31 | 30 |
| switch-b2 | ether2 | 51.850 | 55.850 | 10 | 10 |
| switch-b2 | ether3 | 51.850 | 55.850 | 41 | 42 |
| switch-b2 | ether4 | 51.850 | 55.850 | 41 | 42 |
| switch-b2 | host1 | 51.850 | 55.850 | 41 | 42 |
| switch-b2 | inter-pair | 51.850 | 55.850 | 41 | 42 |
| switch-b2 | mgmt | 51.850 | 55.850 | 31 | 30 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.52767 to 57.9586 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.439435 to 58.0285 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.52767 to 57.9586 s, switch-a2 -0.48909 to 58.0013 s, switch-b1 -0.439435 to 58.0285 s, switch-b2 -0.412163 to 58.0702 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.176 | test | inter-pair-member-two-way-loss started in lab two-pair |
| -0.567 | state | lab state before the test, try 1: pass |
| -0.528 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.489 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.439 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.412 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.398 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.152 | state | check before the steps: pass |
| -0.152 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.152 | state | All four switches run with spanning tree off. pass |
| -0.152 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.152 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.152 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.152 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.152 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.151 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.151 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.150 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.116 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.115 | capture | started at host2:eth1 |
| -0.115 | capture | started at host2:eth2 |
| -0.115 | capture | started at switch-a1:eth1 |
| -0.115 | capture | started at switch-a1:eth2 |
| -0.115 | capture | started at switch-a2:eth1 |
| -0.064 | capture | started at switch-a2:eth2 |
| -0.064 | capture | started at switch-b1:eth1 |
| -0.064 | capture | started at switch-b1:eth2 |
| -0.064 | capture | started at switch-b2:eth1 |
| -0.064 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.023 | quiet window | clean |
| 4.023 | step | Baseline |
| 8.058 | state | Baseline pass |
| 8.058 | step | Inter-pair member loses frames in both directions |
| 8.065 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.076 | fault | read back the rule for switch-a1:eth2 |
| 8.097 | host1-to-host2 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.273 s, request absent at destination; lost requests seen at host1:eth1 242 of 242, host1:eth2 0 of 242, host2:eth1 0 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 8.105 | host2-to-host1 | 242 pings lost at one ping every 100 ms, traffic stopped for 25.064 to 25.272 s, request absent at destination; lost requests seen at host1:eth1 0 of 242, host1:eth2 0 of 242, host2:eth1 242 of 242, host2:eth2 0 of 242, switch-a1:eth2 0 of 242, switch-a2:eth2 0 of 242, switch-b1:eth2 0 of 242, switch-b2:eth2 0 of 242 |
| 33.171 | state | Inter-pair member loses frames in both directions pass |
| 33.171 | step | Inter-pair impairment cleared |
| 33.193 | fault | removed the rule for switch-a1:eth2, 443 packets dropped |
| 33.483 | recovery | full lab state after clearing the rule is fail |
| 33.939 | recovery | full lab state after clearing the rule is fail |
| 34.390 | recovery | full lab state after clearing the rule is fail |
| 34.856 | recovery | full lab state after clearing the rule is fail |
| 35.312 | recovery | full lab state after clearing the rule is fail |
| 35.759 | recovery | full lab state after clearing the rule is fail |
| 36.215 | recovery | full lab state after clearing the rule is fail |
| 36.672 | recovery | full lab state after clearing the rule is fail |
| 37.120 | recovery | full lab state after clearing the rule is fail |
| 37.568 | recovery | full lab state after clearing the rule is fail |
| 38.027 | recovery | full lab state after clearing the rule is fail |
| 38.483 | recovery | full lab state after clearing the rule is fail |
| 38.935 | recovery | full lab state after clearing the rule is fail |
| 39.381 | recovery | full lab state after clearing the rule is fail |
| 39.838 | recovery | full lab state after clearing the rule is fail |
| 40.294 | recovery | full lab state after clearing the rule is fail |
| 40.740 | recovery | full lab state after clearing the rule is fail |
| 41.185 | recovery | full lab state after clearing the rule is fail |
| 41.642 | recovery | full lab state after clearing the rule is fail |
| 42.089 | recovery | full lab state after clearing the rule is fail |
| 42.547 | recovery | full lab state after clearing the rule is fail |
| 43.003 | recovery | full lab state after clearing the rule is fail |
| 43.448 | recovery | full lab state after clearing the rule is fail |
| 43.904 | recovery | full lab state after clearing the rule is fail |
| 44.352 | recovery | full lab state after clearing the rule is fail |
| 44.809 | recovery | full lab state after clearing the rule is fail |
| 45.256 | recovery | full lab state after clearing the rule is fail |
| 45.712 | recovery | full lab state after clearing the rule is fail |
| 46.155 | recovery | full lab state after clearing the rule is fail |
| 46.614 | recovery | full lab state after clearing the rule is fail |
| 47.071 | recovery | full lab state after clearing the rule is fail |
| 47.517 | recovery | full lab state after clearing the rule is pass |
| 52.517 | step | Inter-pair bond recovery |
| 56.518 | state | MLAG-state sampling stopped |
| 56.518 | steps | last step ended |
| 57.407 | state | check after the steps: pass |
| 57.407 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.407 | state | All four switches run with spanning tree off. pass |
| 57.407 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.407 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.407 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.408 | streams | measurement ended; captures wait for final replies |
| 57.920 | stopped | captures and streams stopped |
| 57.959 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.001 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.028 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.070 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.074 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
