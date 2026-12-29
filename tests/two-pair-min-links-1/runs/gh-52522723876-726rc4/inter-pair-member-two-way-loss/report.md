# FAIL — inter-pair-member-two-way-loss

Drop every frame in both directions on the inter-pair bond member between switch-a1 and switch-b1 while carrier stays up. Measure failover to the surviving member and any outage when the impaired member returns.

- Step Inter-pair member loses frames in both directions is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Inter-pair member loses frames in both directions | host1:bond0 → host2:bond0 | 4 s | 241 at one ping every 100 ms | 24.96 to 25.169 s | fail |
| Inter-pair member loses frames in both directions | host2:bond0 → host1:bond0 | 4 s | 241 at one ping every 100 ms | 24.959 to 25.169 s | fail |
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
- switch-a1:eth1 · 278 frames (139 from 52:54:00:31:a6:01, 139 from 52:54:00:59:ad:01), most in 10 s: 56, from 4.07729 s (Baseline), most in 1 s: 12 · pass.
- switch-a2:eth1 · 278 frames (139 from 52:54:00:31:a6:01, 139 from 52:54:00:59:ad:01), most in 10 s: 56, from 4.0773 s (Baseline), most in 1 s: 12 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 280 frames (140 from 52:54:00:60:b1:01, 140 from 52:54:00:ef:0d:01), most in 10 s: 56, from 6.89985 s (Baseline), most in 1 s: 12 · pass.
- switch-b2:eth1 · 280 frames (140 from 52:54:00:60:b1:01, 140 from 52:54:00:ef:0d:01), most in 10 s: 56, from 6.89983 s (Baseline), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 58 samples, 0 unreachable, longest interval 1.00009 s.
- switch-a2 · 58 samples, 0 unreachable, longest interval 1.00014 s.
- switch-b1 · 58 samples, 0 unreachable, longest interval 1.00064 s.
- switch-b2 · 58 samples, 0 unreachable, longest interval 1.00024 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.148 | 3.852 | 175 | 133 |
| switch-a1 | ether2 | -0.148 | 3.852 | 32 | 30 |
| switch-a1 | ether3 | -0.148 | 3.852 | 94 | 90 |
| switch-a1 | ether4 | -0.148 | 3.852 | 94 | 86 |
| switch-a1 | host2 | -0.148 | 3.852 | 94 | 86 |
| switch-a1 | inter-pair | -0.148 | 3.852 | 94 | 90 |
| switch-a1 | lo | -0.148 | 3.852 | 1 | 1 |
| switch-a1 | mgmt | -0.148 | 3.852 | 177 | 133 |
| switch-a2 | ether1 | -0.148 | 3.852 | 180 | 140 |
| switch-a2 | ether2 | -0.148 | 3.852 | 30 | 38 |
| switch-a2 | ether3 | -0.148 | 3.852 | 50 | 51 |
| switch-a2 | ether4 | -0.148 | 3.852 | 55 | 48 |
| switch-a2 | host2 | -0.148 | 3.852 | 55 | 48 |
| switch-a2 | inter-pair | -0.148 | 3.852 | 50 | 51 |
| switch-a2 | lo | -0.148 | 3.852 | 1 | 1 |
| switch-a2 | mgmt | -0.148 | 3.852 | 182 | 138 |
| switch-b1 | ether1 | -0.147 | 3.854 | 181 | 143 |
| switch-b1 | ether2 | -0.147 | 3.854 | 44 | 32 |
| switch-b1 | ether3 | -0.147 | 3.854 | 97 | 98 |
| switch-b1 | ether4 | -0.147 | 3.854 | 98 | 95 |
| switch-b1 | host1 | -0.147 | 3.854 | 98 | 95 |
| switch-b1 | inter-pair | -0.147 | 3.854 | 97 | 98 |
| switch-b1 | lo | -0.147 | 3.854 | 1 | 1 |
| switch-b1 | mgmt | -0.147 | 3.854 | 183 | 139 |
| switch-b2 | ether1 | -0.147 | 3.853 | 182 | 143 |
| switch-b2 | ether2 | -0.147 | 3.853 | 48 | 68 |
| switch-b2 | ether3 | -0.147 | 3.853 | 54 | 53 |
| switch-b2 | ether4 | -0.147 | 3.853 | 57 | 52 |
| switch-b2 | host1 | -0.147 | 3.853 | 57 | 52 |
| switch-b2 | inter-pair | -0.147 | 3.853 | 54 | 53 |
| switch-b2 | lo | -0.147 | 3.853 | 1 | 1 |
| switch-b2 | mgmt | -0.147 | 3.853 | 184 | 137 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.852 | 7.852 | 36 | 27 |
| switch-a1 | ether2 | 3.852 | 7.852 | 13 | 10 |
| switch-a1 | ether3 | 3.852 | 7.852 | 81 | 82 |
| switch-a1 | ether4 | 3.852 | 7.852 | 82 | 81 |
| switch-a1 | host2 | 3.852 | 7.852 | 82 | 81 |
| switch-a1 | inter-pair | 3.852 | 7.852 | 81 | 82 |
| switch-a1 | mgmt | 3.852 | 7.852 | 36 | 27 |
| switch-a2 | ether1 | 3.852 | 7.852 | 34 | 26 |
| switch-a2 | ether2 | 3.852 | 7.852 | 10 | 13 |
| switch-a2 | ether3 | 3.852 | 7.852 | 42 | 42 |
| switch-a2 | ether4 | 3.852 | 7.852 | 42 | 42 |
| switch-a2 | host2 | 3.852 | 7.852 | 42 | 42 |
| switch-a2 | inter-pair | 3.852 | 7.852 | 42 | 42 |
| switch-a2 | mgmt | 3.852 | 7.852 | 34 | 25 |
| switch-b1 | ether1 | 3.854 | 7.853 | 38 | 29 |
| switch-b1 | ether2 | 3.854 | 7.853 | 13 | 10 |
| switch-b1 | ether3 | 3.854 | 7.853 | 82 | 81 |
| switch-b1 | ether4 | 3.854 | 7.853 | 81 | 82 |
| switch-b1 | host1 | 3.854 | 7.853 | 81 | 82 |
| switch-b1 | inter-pair | 3.854 | 7.853 | 82 | 81 |
| switch-b1 | mgmt | 3.854 | 7.853 | 38 | 28 |
| switch-b2 | ether1 | 3.853 | 7.853 | 27 | 22 |
| switch-b2 | ether2 | 3.853 | 7.853 | 6 | 8 |
| switch-b2 | ether3 | 3.853 | 7.853 | 32 | 32 |
| switch-b2 | ether4 | 3.853 | 7.853 | 32 | 32 |
| switch-b2 | host1 | 3.853 | 7.853 | 32 | 32 |
| switch-b2 | inter-pair | 3.853 | 7.853 | 32 | 32 |
| switch-b2 | mgmt | 3.853 | 7.853 | 27 | 21 |

**Inter-pair member loses frames in both directions**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.852 | 32.852 | 200 | 182 |
| switch-a1 | ether2 | 7.852 | 32.852 | 65 | 67 |
| switch-a1 | ether3 | 7.852 | 32.852 | 225 | 6 |
| switch-a1 | ether4 | 7.852 | 32.852 | 34 | 269 |
| switch-a1 | host2 | 7.852 | 32.852 | 34 | 269 |
| switch-a1 | inter-pair | 7.852 | 32.852 | 225 | 6 |
| switch-a1 | lo | 7.852 | 32.852 | 1 | 1 |
| switch-a1 | mgmt | 7.852 | 32.852 | 202 | 183 |
| switch-a2 | ether1 | 7.852 | 32.852 | 198 | 168 |
| switch-a2 | ether2 | 7.852 | 32.852 | 67 | 65 |
| switch-a2 | ether3 | 7.852 | 32.852 | 268 | 268 |
| switch-a2 | ether4 | 7.852 | 32.852 | 272 | 265 |
| switch-a2 | host2 | 7.852 | 32.852 | 272 | 265 |
| switch-a2 | inter-pair | 7.852 | 32.852 | 268 | 268 |
| switch-a2 | lo | 7.852 | 32.852 | 1 | 1 |
| switch-a2 | mgmt | 7.852 | 32.852 | 200 | 170 |
| switch-b1 | ether1 | 7.853 | 32.853 | 186 | 182 |
| switch-b1 | ether2 | 7.853 | 32.853 | 62 | 63 |
| switch-b1 | ether3 | 7.853 | 32.853 | 214 | 6 |
| switch-b1 | ether4 | 7.853 | 32.853 | 33 | 259 |
| switch-b1 | host1 | 7.853 | 32.853 | 33 | 259 |
| switch-b1 | inter-pair | 7.853 | 32.853 | 214 | 6 |
| switch-b1 | lo | 7.853 | 32.853 | 1 | 1 |
| switch-b1 | mgmt | 7.853 | 32.853 | 188 | 184 |
| switch-b2 | ether1 | 7.853 | 32.853 | 205 | 190 |
| switch-b2 | ether2 | 7.853 | 32.853 | 71 | 71 |
| switch-b2 | ether3 | 7.853 | 32.853 | 278 | 278 |
| switch-b2 | ether4 | 7.853 | 32.853 | 282 | 275 |
| switch-b2 | host1 | 7.853 | 32.853 | 282 | 275 |
| switch-b2 | inter-pair | 7.853 | 32.853 | 278 | 278 |
| switch-b2 | lo | 7.853 | 32.853 | 1 | 1 |
| switch-b2 | mgmt | 7.853 | 32.853 | 207 | 192 |

**Inter-pair impairment cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 32.852 | 52.852 | 1344 | 1088 |
| switch-a1 | ether2 | 32.852 | 52.852 | 48 | 47 |
| switch-a1 | ether3 | 32.852 | 52.852 | 389 | 385 |
| switch-a1 | ether4 | 32.852 | 52.852 | 396 | 401 |
| switch-a1 | host2 | 32.852 | 52.852 | 396 | 401 |
| switch-a1 | inter-pair | 32.852 | 52.852 | 389 | 385 |
| switch-a1 | mgmt | 32.852 | 52.852 | 1344 | 1088 |
| switch-a2 | ether1 | 32.852 | 52.852 | 1353 | 1089 |
| switch-a2 | ether2 | 32.852 | 52.852 | 47 | 48 |
| switch-a2 | ether3 | 32.852 | 52.852 | 210 | 210 |
| switch-a2 | ether4 | 32.852 | 52.852 | 210 | 211 |
| switch-a2 | host2 | 32.852 | 52.852 | 210 | 211 |
| switch-a2 | inter-pair | 32.852 | 52.852 | 210 | 210 |
| switch-a2 | mgmt | 32.852 | 52.852 | 1353 | 1089 |
| switch-b1 | ether1 | 32.853 | 52.853 | 1348 | 1089 |
| switch-b1 | ether2 | 32.853 | 52.853 | 48 | 47 |
| switch-b1 | ether3 | 32.853 | 52.853 | 377 | 365 |
| switch-b1 | ether4 | 32.853 | 52.853 | 377 | 390 |
| switch-b1 | host1 | 32.853 | 52.853 | 377 | 390 |
| switch-b1 | inter-pair | 32.853 | 52.853 | 377 | 365 |
| switch-b1 | mgmt | 32.853 | 52.853 | 1348 | 1089 |
| switch-b2 | ether1 | 32.853 | 52.853 | 1350 | 1091 |
| switch-b2 | ether2 | 32.853 | 52.853 | 47 | 48 |
| switch-b2 | ether3 | 32.853 | 52.853 | 210 | 210 |
| switch-b2 | ether4 | 32.853 | 52.853 | 210 | 211 |
| switch-b2 | host1 | 32.853 | 52.853 | 210 | 211 |
| switch-b2 | inter-pair | 32.853 | 52.853 | 210 | 210 |
| switch-b2 | mgmt | 32.853 | 52.853 | 1350 | 1091 |

**Inter-pair bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 52.852 | 56.852 | 35 | 26 |
| switch-a1 | ether2 | 52.852 | 56.852 | 10 | 10 |
| switch-a1 | ether3 | 52.852 | 56.852 | 79 | 79 |
| switch-a1 | ether4 | 52.852 | 56.852 | 79 | 80 |
| switch-a1 | host2 | 52.852 | 56.852 | 79 | 80 |
| switch-a1 | inter-pair | 52.852 | 56.852 | 79 | 79 |
| switch-a1 | mgmt | 52.852 | 56.852 | 35 | 26 |
| switch-a2 | ether1 | 52.852 | 56.852 | 33 | 29 |
| switch-a2 | ether2 | 52.852 | 56.852 | 10 | 10 |
| switch-a2 | ether3 | 52.852 | 56.852 | 42 | 42 |
| switch-a2 | ether4 | 52.852 | 56.852 | 42 | 42 |
| switch-a2 | host2 | 52.852 | 56.852 | 42 | 42 |
| switch-a2 | inter-pair | 52.852 | 56.852 | 42 | 42 |
| switch-a2 | mgmt | 52.852 | 56.852 | 33 | 29 |
| switch-b1 | ether1 | 52.853 | 56.853 | 38 | 34 |
| switch-b1 | ether2 | 52.853 | 56.853 | 12 | 12 |
| switch-b1 | ether3 | 52.853 | 56.853 | 101 | 101 |
| switch-b1 | ether4 | 52.853 | 56.853 | 101 | 102 |
| switch-b1 | host1 | 52.853 | 56.853 | 101 | 102 |
| switch-b1 | inter-pair | 52.853 | 56.853 | 101 | 101 |
| switch-b1 | mgmt | 52.853 | 56.853 | 38 | 34 |
| switch-b2 | ether1 | 52.853 | 56.853 | 34 | 30 |
| switch-b2 | ether2 | 52.853 | 56.853 | 8 | 8 |
| switch-b2 | ether3 | 52.853 | 56.853 | 42 | 42 |
| switch-b2 | ether4 | 52.853 | 56.853 | 42 | 42 |
| switch-b2 | host1 | 52.853 | 56.853 | 42 | 42 |
| switch-b2 | inter-pair | 52.853 | 56.853 | 42 | 42 |
| switch-b2 | mgmt | 52.853 | 56.853 | 36 | 30 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.599213 to 58.3826 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-b1 -0.532236 to 58.4366 s | must\_not ether3 link down | pass | not logged |
| Whole test | switch-a1 -0.599213 to 58.3826 s, switch-a2 -0.561948 to 58.4092 s, switch-b1 -0.532236 to 58.4366 s, switch-b2 -0.493157 to 58.4728 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.438 | test | inter-pair-member-two-way-loss started in lab two-pair-min-links-1 |
| -0.630 | state | lab state before the test, try 1: pass |
| -0.599 | switch-a1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.562 | switch-a2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.532 | switch-b1 log | script,info networka inter-pair-member-two-way-loss start |
| -0.493 | switch-b2 log | script,info networka inter-pair-member-two-way-loss start |
| -0.487 | switch log | marker 'networka inter-pair-member-two-way-loss start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.149 | state | check before the steps: pass |
| -0.149 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.149 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.149 | state | All four switches run with spanning tree off. pass |
| -0.149 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.149 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.149 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.149 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.149 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.149 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.148 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.148 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.147 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.117 | capture | started at host1:bond0 |
| -0.116 | capture | started at host1:eth1 |
| -0.116 | capture | started at host1:eth2 |
| -0.116 | capture | started at host1:via-secondaries |
| -0.116 | capture | started at host2:bond0 |
| -0.116 | capture | started at host2:eth1 |
| -0.114 | capture | started at host2:eth2 |
| -0.114 | capture | started at switch-a1:eth2 |
| -0.064 | capture | started at switch-a1:eth1 |
| -0.064 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-a2:eth2 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.989 | quiet window | clean |
| 3.989 | step | Baseline |
| 8.023 | state | Baseline pass |
| 8.024 | step | Inter-pair member loses frames in both directions |
| 8.121 | fault | applying the rule for switch-a1:eth2 on switch-a1:eth2, switch-b1:eth2 |
| 8.138 | fault | read back the rule for switch-a1:eth2 |
| 8.195 | host2-to-host1 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.959 to 25.169 s, request absent at destination; lost requests seen at host1:eth1 0 of 241, host1:eth2 0 of 241, host2:eth1 241 of 241, host2:eth2 0 of 241, switch-a1:eth2 0 of 241, switch-a2:eth2 0 of 241, switch-b1:eth2 0 of 241, switch-b2:eth2 0 of 241 |
| 8.202 | host1-to-host2 | 241 pings lost at one ping every 100 ms, traffic stopped for 24.96 to 25.169 s, request absent at destination; lost requests seen at host1:eth1 241 of 241, host1:eth2 0 of 241, host2:eth1 0 of 241, host2:eth2 0 of 241, switch-a1:eth2 0 of 241, switch-a2:eth2 0 of 241, switch-b1:eth2 0 of 241, switch-b2:eth2 0 of 241 |
| 33.233 | state | Inter-pair member loses frames in both directions pass |
| 33.233 | step | Inter-pair impairment cleared |
| 33.255 | fault | removed the rule for switch-a1:eth2, 443 packets dropped |
| 33.602 | recovery | full lab state after clearing the rule is fail |
| 34.156 | recovery | full lab state after clearing the rule is fail |
| 34.708 | recovery | full lab state after clearing the rule is fail |
| 35.257 | recovery | full lab state after clearing the rule is fail |
| 35.806 | recovery | full lab state after clearing the rule is fail |
| 36.355 | recovery | full lab state after clearing the rule is fail |
| 36.912 | recovery | full lab state after clearing the rule is fail |
| 37.472 | recovery | full lab state after clearing the rule is fail |
| 38.028 | recovery | full lab state after clearing the rule is fail |
| 38.574 | recovery | full lab state after clearing the rule is fail |
| 39.119 | recovery | full lab state after clearing the rule is fail |
| 39.666 | recovery | full lab state after clearing the rule is fail |
| 40.190 | recovery | full lab state after clearing the rule is fail |
| 40.735 | recovery | full lab state after clearing the rule is fail |
| 41.283 | recovery | full lab state after clearing the rule is fail |
| 41.823 | recovery | full lab state after clearing the rule is fail |
| 42.381 | recovery | full lab state after clearing the rule is fail |
| 42.937 | recovery | full lab state after clearing the rule is fail |
| 43.485 | recovery | full lab state after clearing the rule is fail |
| 44.046 | recovery | full lab state after clearing the rule is fail |
| 44.593 | recovery | full lab state after clearing the rule is fail |
| 45.152 | recovery | full lab state after clearing the rule is fail |
| 45.700 | recovery | full lab state after clearing the rule is fail |
| 46.239 | recovery | full lab state after clearing the rule is fail |
| 46.787 | recovery | full lab state after clearing the rule is fail |
| 47.335 | recovery | full lab state after clearing the rule is fail |
| 47.884 | recovery | full lab state after clearing the rule is pass |
| 52.884 | step | Inter-pair bond recovery |
| 56.884 | state | MLAG-state sampling stopped |
| 56.885 | steps | last step ended |
| 57.846 | state | check after the steps: pass |
| 57.846 | state | All four switches run RouterOS 7.26rc4. pass |
| 57.846 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 57.846 | state | All four switches run with spanning tree off. pass |
| 57.846 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 57.846 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 57.846 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 57.846 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 57.846 | state | Both cables of every host are eligible in its LACP bond. pass |
| 57.847 | streams | measurement ended; captures wait for final replies |
| 58.360 | stopped | captures and streams stopped |
| 58.383 | switch-a1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.409 | switch-a2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.437 | switch-b1 log | script,info networka inter-pair-member-two-way-loss end |
| 58.473 | switch-b2 log | script,info networka inter-pair-member-two-way-loss end |
| 58.482 | switch log | marker 'networka inter-pair-member-two-way-loss end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
