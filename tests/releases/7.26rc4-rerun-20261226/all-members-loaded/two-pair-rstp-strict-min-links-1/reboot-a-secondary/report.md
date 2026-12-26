# FAIL — reboot-a-secondary

Reboot switch-a2 in its checked MLAG secondary role of pair A and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- After the steps, host1-via-secondaries-to-host2: 219 pings lost in total at one ping every 100 ms, longest measured outage at least 22.672 s, 0 duplicated.
- Step Reboot switch-a2 is fail.
- Step Reboot recovery is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 | host1:via-secondaries → host2:bond0 | 5 s | 305 at one ping every 100 ms | at least 22.672 s | fail |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-secondaries → host2:bond0 | 0 s | 219 at one ping every 100 ms | at least 22.672 s | fail |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · fail

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 219 pings lost in total at one ping every 100 ms, longest measured outage at least 22.672 s · 0 duplicates

## Reboot of switch-a2

Reboot switch-a2 · pass

- Uptime before dispatch was 60 s. The switch reported 5 s at +8.36492 s.
- Full lab state was pass at +18.2333 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-b1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-b2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 201 frames (98 from 52:54:00:31:fd:01, 103 from 52:54:00:c5:62:01), most in 10 s: 89, from 23.6328 s (Reboot switch-a2), most in 1 s: 45 · pass.
- switch-a2:eth1 · 201 frames (98 from 52:54:00:31:fd:01, 103 from 52:54:00:c5:62:01), most in 10 s: 89, from 23.6328 s (Reboot switch-a2), most in 1 s: 45 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 270 frames (135 from 52:54:00:3c:b0:01, 135 from 52:54:00:41:b8:01), most in 10 s: 76, from 15.1386 s (Reboot switch-a2), most in 1 s: 20 · pass.
- switch-b2:eth1 · 270 frames (135 from 52:54:00:3c:b0:01, 135 from 52:54:00:41:b8:01), most in 10 s: 76, from 15.1386 s (Reboot switch-a2), most in 1 s: 20 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 46 samples, 0 unreachable, longest interval 1.00013 s.
- switch-a2 · 41 samples, 2 unreachable, longest interval 5.01908 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00276 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.0026 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2**: first state other than connected: switch-a1 connecting at 8.816 s; first unreachable sample: switch-a2 at 8.816 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 46.883 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.185 | 3.815 | 227 | 181 |
| switch-a1 | ether2 | -0.185 | 3.815 | 138 | 47 |
| switch-a1 | ether3 | -0.185 | 3.815 | 170 | 108 |
| switch-a1 | ether4 | -0.185 | 3.815 | 108 | 163 |
| switch-a1 | host2 | -0.185 | 3.815 | 108 | 163 |
| switch-a1 | inter-pair | -0.185 | 3.815 | 170 | 108 |
| switch-a1 | lo | -0.185 | 3.815 | 1 | 1 |
| switch-a1 | mgmt | -0.185 | 3.815 | 228 | 173 |
| switch-a2 | ether1 | -0.184 | 3.816 | 212 | 173 |
| switch-a2 | ether2 | -0.184 | 3.816 | 31 | 115 |
| switch-a2 | ether3 | -0.184 | 3.816 | 55 | 51 |
| switch-a2 | ether4 | -0.184 | 3.816 | 54 | 48 |
| switch-a2 | host2 | -0.184 | 3.816 | 54 | 48 |
| switch-a2 | inter-pair | -0.184 | 3.816 | 55 | 51 |
| switch-a2 | lo | -0.184 | 3.816 | 1 | 1 |
| switch-a2 | mgmt | -0.184 | 3.816 | 214 | 168 |
| switch-b1 | ether1 | -0.184 | 3.817 | 236 | 181 |
| switch-b1 | ether2 | -0.184 | 3.817 | 119 | 37 |
| switch-b1 | ether3 | -0.184 | 3.817 | 100 | 167 |
| switch-b1 | ether4 | -0.184 | 3.817 | 166 | 93 |
| switch-b1 | host1 | -0.184 | 3.817 | 166 | 93 |
| switch-b1 | inter-pair | -0.184 | 3.817 | 100 | 167 |
| switch-b1 | lo | -0.184 | 3.817 | 1 | 1 |
| switch-b1 | mgmt | -0.184 | 3.817 | 239 | 177 |
| switch-b2 | ether1 | -0.183 | 3.817 | 231 | 171 |
| switch-b2 | ether2 | -0.183 | 3.817 | 37 | 119 |
| switch-b2 | ether3 | -0.183 | 3.817 | 51 | 56 |
| switch-b2 | ether4 | -0.183 | 3.817 | 55 | 48 |
| switch-b2 | host1 | -0.183 | 3.817 | 55 | 48 |
| switch-b2 | inter-pair | -0.183 | 3.817 | 51 | 56 |
| switch-b2 | lo | -0.183 | 3.817 | 1 | 1 |
| switch-b2 | mgmt | -0.183 | 3.817 | 233 | 166 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.815 | 7.816 | 34 | 31 |
| switch-a1 | ether2 | 3.815 | 7.816 | 91 | 10 |
| switch-a1 | ether3 | 3.815 | 7.816 | 163 | 83 |
| switch-a1 | ether4 | 3.815 | 7.816 | 84 | 161 |
| switch-a1 | host2 | 3.815 | 7.816 | 84 | 161 |
| switch-a1 | inter-pair | 3.815 | 7.816 | 163 | 83 |
| switch-a1 | mgmt | 3.815 | 7.816 | 34 | 31 |
| switch-a2 | ether1 | 3.816 | 7.816 | 30 | 29 |
| switch-a2 | ether2 | 3.816 | 7.816 | 10 | 91 |
| switch-a2 | ether3 | 3.816 | 7.816 | 43 | 42 |
| switch-a2 | ether4 | 3.816 | 7.816 | 43 | 43 |
| switch-a2 | host2 | 3.816 | 7.816 | 43 | 43 |
| switch-a2 | inter-pair | 3.816 | 7.816 | 43 | 42 |
| switch-a2 | mgmt | 3.816 | 7.816 | 30 | 29 |
| switch-b1 | ether1 | 3.817 | 7.818 | 37 | 30 |
| switch-b1 | ether2 | 3.817 | 7.818 | 92 | 11 |
| switch-b1 | ether3 | 3.817 | 7.818 | 83 | 163 |
| switch-b1 | ether4 | 3.817 | 7.818 | 161 | 84 |
| switch-b1 | host1 | 3.817 | 7.818 | 161 | 84 |
| switch-b1 | inter-pair | 3.817 | 7.818 | 83 | 163 |
| switch-b1 | mgmt | 3.817 | 7.818 | 35 | 29 |
| switch-b2 | ether1 | 3.817 | 7.817 | 35 | 30 |
| switch-b2 | ether2 | 3.817 | 7.817 | 11 | 92 |
| switch-b2 | ether3 | 3.817 | 7.817 | 42 | 43 |
| switch-b2 | ether4 | 3.817 | 7.817 | 43 | 43 |
| switch-b2 | host1 | 3.817 | 7.817 | 43 | 43 |
| switch-b2 | inter-pair | 3.817 | 7.817 | 42 | 43 |
| switch-b2 | mgmt | 3.817 | 7.817 | 35 | 30 |

**Reboot switch-a2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.816 | 41.819 | 434 | 350 |
| switch-a1 | ether2 | 7.816 | 41.819 | 441 | 84 |
| switch-a1 | ether3 | 7.816 | 41.819 | 1420 | 755 |
| switch-a1 | ether4 | 7.816 | 41.819 | 754 | 1400 |
| switch-a1 | bridge | 7.816 | 41.819 | 4 | 0 |
| switch-a1 | host2 | 7.816 | 41.819 | 754 | 1400 |
| switch-a1 | inter-pair | 7.816 | 41.819 | 1420 | 755 |
| switch-a1 | lo | 7.816 | 41.819 | 1 | 1 |
| switch-a1 | mgmt | 7.816 | 41.819 | 435 | 349 |
| switch-a2 | ether1 | 7.816 | 41.964 | 466 | 355 |
| switch-a2 | ether2 | 7.816 | 41.964 | 74 | 408 |
| switch-a2 | ether3 | 7.816 | 41.964 | 34 | 86 |
| switch-a2 | ether4 | 7.816 | 41.964 | 37 | 30 |
| switch-a2 | bridge | 7.816 | 41.964 | 10 | 0 |
| switch-a2 | host2 | 7.816 | 41.964 | 37 | 30 |
| switch-a2 | inter-pair | 7.816 | 41.964 | 34 | 86 |
| switch-a2 | lo | 7.816 | 41.964 | 1 | 1 |
| switch-a2 | mgmt | 7.816 | 41.964 | 440 | 337 |
| switch-b1 | ether1 | 7.818 | 41.825 | 457 | 348 |
| switch-b1 | ether2 | 7.818 | 41.825 | 764 | 336 |
| switch-b1 | ether3 | 7.818 | 41.825 | 755 | 1420 |
| switch-b1 | ether4 | 7.818 | 41.825 | 1406 | 689 |
| switch-b1 | host1 | 7.818 | 41.825 | 1406 | 689 |
| switch-b1 | inter-pair | 7.818 | 41.825 | 755 | 1420 |
| switch-b1 | lo | 7.818 | 41.825 | 1 | 1 |
| switch-b1 | mgmt | 7.818 | 41.825 | 458 | 346 |
| switch-b2 | ether1 | 7.817 | 41.823 | 477 | 351 |
| switch-b2 | ether2 | 7.817 | 41.823 | 336 | 764 |
| switch-b2 | ether3 | 7.817 | 41.823 | 132 | 50 |
| switch-b2 | ether4 | 7.817 | 41.823 | 53 | 360 |
| switch-b2 | host1 | 7.817 | 41.823 | 53 | 360 |
| switch-b2 | inter-pair | 7.817 | 41.823 | 132 | 50 |
| switch-b2 | lo | 7.817 | 41.823 | 1 | 1 |
| switch-b2 | mgmt | 7.817 | 41.823 | 478 | 350 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 41.819 | 44.820 | 28 | 22 |
| switch-a1 | ether2 | 41.819 | 44.820 | 64 | 8 |
| switch-a1 | ether3 | 41.819 | 44.820 | 117 | 60 |
| switch-a1 | ether4 | 41.819 | 44.820 | 60 | 116 |
| switch-a1 | host2 | 41.819 | 44.820 | 60 | 116 |
| switch-a1 | inter-pair | 41.819 | 44.820 | 117 | 60 |
| switch-a1 | mgmt | 41.819 | 44.820 | 28 | 22 |
| switch-a2 | ether1 | 41.964 | 44.964 | 24 | 23 |
| switch-a2 | ether2 | 41.964 | 44.964 | 8 | 66 |
| switch-a2 | ether3 | 41.964 | 44.964 | 3 | 2 |
| switch-a2 | ether4 | 41.964 | 44.964 | 3 | 3 |
| switch-a2 | host2 | 41.964 | 44.964 | 3 | 3 |
| switch-a2 | inter-pair | 41.964 | 44.964 | 3 | 2 |
| switch-a2 | mgmt | 41.964 | 44.964 | 24 | 23 |
| switch-b1 | ether1 | 41.825 | 44.826 | 30 | 20 |
| switch-b1 | ether2 | 41.825 | 44.826 | 67 | 38 |
| switch-b1 | ether3 | 41.825 | 44.826 | 61 | 120 |
| switch-b1 | ether4 | 41.825 | 44.826 | 119 | 61 |
| switch-b1 | host1 | 41.825 | 44.826 | 119 | 61 |
| switch-b1 | inter-pair | 41.825 | 44.826 | 61 | 120 |
| switch-b1 | mgmt | 41.825 | 44.826 | 30 | 20 |
| switch-b2 | ether1 | 41.823 | 44.823 | 30 | 21 |
| switch-b2 | ether2 | 41.823 | 44.823 | 38 | 66 |
| switch-b2 | ether3 | 41.823 | 44.823 | 3 | 3 |
| switch-b2 | ether4 | 41.823 | 44.823 | 3 | 32 |
| switch-b2 | host1 | 41.823 | 44.823 | 3 | 32 |
| switch-b2 | inter-pair | 41.823 | 44.823 | 3 | 3 |
| switch-b2 | mgmt | 41.823 | 44.823 | 30 | 21 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00255 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.00091 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.183 | 3.821 | 80 | 155 |
| host1 | eth2 | -0.183 | 3.821 | 42 | 41 |
| host2 | eth1 | -0.183 | 3.818 | 156 | 79 |
| host2 | eth2 | -0.183 | 3.818 | 42 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.821 | 7.821 | 82 | 157 |
| host1 | eth2 | 3.821 | 7.821 | 42 | 42 |
| host2 | eth1 | 3.818 | 7.819 | 157 | 82 |
| host2 | eth2 | 3.818 | 7.819 | 42 | 42 |

**Reboot switch-a2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.821 | 41.826 | 689 | 1406 |
| host1 | eth2 | 7.821 | 41.826 | 360 | 53 |
| host2 | eth1 | 7.819 | 41.824 | 1400 | 754 |
| host2 | eth2 | 7.819 | 41.824 | 48 | 53 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.826 | 44.826 | 61 | 119 |
| host1 | eth2 | 41.826 | 44.826 | 32 | 3 |
| host2 | eth1 | 41.824 | 44.825 | 119 | 61 |
| host2 | eth2 | 41.824 | 44.825 | 3 | 2 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 451 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 451 frames at one every 100 ms, 0 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.814167 to 47.4883 s, switch-a2 -0.768804 to 47.5179 s, switch-b1 -0.736248 to 47.5536 s, switch-b2 -0.696666 to 47.5917 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.820 | test | reboot-a-secondary started in lab two-pair-rstp-strict-min-links-1 |
| -0.852 | state | lab state before the test, try 1: pass |
| -0.814 | switch-a1 log | script,info networka reboot-a-secondary start |
| -0.769 | switch-a2 log | script,info networka reboot-a-secondary start |
| -0.736 | switch-b1 log | script,info networka reboot-a-secondary start |
| -0.697 | switch-b2 log | script,info networka reboot-a-secondary start |
| -0.690 | switch log | marker 'networka reboot-a-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.198 | state | check before the steps: pass |
| -0.198 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.198 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.198 | state | All four switches run RSTP. pass |
| -0.198 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.198 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.198 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.198 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.198 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.198 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.185 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.185 | state | watching host bonds on host1, host2 |
| -0.185 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.184 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.184 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.183 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.183 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:41:b8:03 |
| -0.183 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:41:b8:03 |
| -0.183 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:fd:03 |
| -0.183 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:31:fd:03 |
| -0.114 | capture | started at host2:bond0 |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host1:eth1 |
| -0.063 | capture | started at host1:eth2 |
| -0.063 | capture | started at host1:via-secondaries |
| -0.063 | capture | started at host2:eth1 |
| -0.063 | capture | started at host2:eth2 |
| -0.063 | capture | started at switch-a1:eth1 |
| -0.063 | capture | started at switch-a2:eth1 |
| -0.063 | capture | started at switch-b1:eth1 |
| -0.063 | capture | started at switch-b1:eth2 |
| -0.063 | capture | started at switch-b2:eth1 |
| -0.063 | capture | started at switch-b2:eth2 |
| -0.009 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.003 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.133 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.134 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.134 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 0.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 2.133 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.133 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.129 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.129 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.129 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.130 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.130 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.495 | quiet window | clean |
| 4.495 | step | Baseline |
| 6.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 6.132 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.132 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.132 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.132 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.495 | step | Reboot switch-a2 |
| 8.583 | reboot | dispatching the reboot to switch-a2 |
| 8.625 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.625 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.627 | reboot | switch-a2 command returned: accepted |
| 8.627 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.627 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.627 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.627 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.627 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.627 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.627 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.627 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.816 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.816 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.827 | host1-via-secondaries-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, request absent at destination; lost requests seen at host1:eth1 0 of 29, host1:eth2 29 of 29, host2:eth1 0 of 29, host2:eth2 0 of 29, switch-b1:eth2 0 of 29, switch-b2:eth2 29 of 29 |
| 10.126 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.126 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.126 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.126 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.126 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.810 | switch-b2 log | interface,info inter-pair link down |
| 11.813 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 11.813 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 11.821 | host2 eth2 | eligible yes → no; between 10.820 and 11.875 s |
| 12.131 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 12.132 | switch-b2 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.132 | switch-b2 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 12.132 | switch-b2 log | bridge,stp ether2:0  becomes Root |
| 12.132 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 12.132 | switch-b2 log | bridge,stp,debug ether2:0  role transition ROOT\_AGREED |
| 14.131 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.132 | switch-b2 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.132 | switch-b2 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 14.821 | host2 eth2 | aggregator 2 → 1, partner system 52:54:00:31:fd:03 → 00:00:00:00:00:00; between 13.820 and 14.868 s |
| 14.836 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.821 | host2 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:c5:62:03; between 14.821 and 15.868 s |
| 16.131 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.131 | switch-b2 log | bridge,stp,debug ether2 rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.131 | switch-b2 log | bridge,stp,debug ether2:0  rcv info SuperiorDesignated |
| 16.131 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.131 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.292 | switch-a2 log | bridge,stp host2:0  becomes Designated |
| 16.292 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.292 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 16.292 | switch-a2 log | bridge,stp host2:0  learning |
| 16.292 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 16.292 | switch-a2 log | bridge,stp host2:0  forwarding |
| 16.292 | switch-a2 log | interface,info lo link up |
| 16.292 | switch-a2 log | interface,info mgmt link up |
| 16.292 | switch-a2 log | interface,info host2 link up |
| 17.860 | switch-b2 log | interface,info inter-pair link up |
| 17.863 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 17.863 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 17.863 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 17.863 | host1-via-secondaries-to-host2 | 57 pings lost at one ping every 100 ms, traffic stopped for 5.828 to 6.032 s, request absent at destination; lost requests seen at host1:eth1 0 of 57, host1:eth2 57 of 57, host2:eth1 0 of 57, host2:eth2 0 of 57, switch-b1:eth2 0 of 57, switch-b2:eth2 54 of 57 |
| 18.131 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.132 | switch-b2 log | bridge,stp ether2:0  becomes Alternate |
| 18.132 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 18.132 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 18.132 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 18.132 | switch-b2 log | bridge,stp,debug ether2:0  role transition ALTERNATE\_PORT |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 18.132 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 18.132 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 18.133 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 18.133 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 18.164 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.164 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.164 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 19.401 | recovery | full lab state after reboot of switch-a2: fail |
| 20.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.132 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.132 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 20.163 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 20.163 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.163 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.163 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 20.553 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 20.917 | switch-a2 log | bridge,warning "bridge" peer link down |
| 21.548 | switch-b2 log | bridge,stp ether2:0  becomes Designated |
| 21.548 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 21.548 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 21.548 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 21.548 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 21.548 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 22.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.133 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.133 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.133 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.133 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 22.133 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 22.164 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.164 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.164 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.634 | switch-a2 log | bridge,stp ether2:0  learning |
| 23.634 | switch-a1 log | bridge,stp ether2:0  learning |
| 23.634 | switch-a2 log | bridge,stp ether2:0  forwarding |
| 23.634 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.634 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.634 | switch-a1 log | bridge,stp ether2:0  forwarding |
| 23.638 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.638 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.638 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.638 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.638 | switch-a2 log | interface,info inter-pair link up |
| 23.645 | switch-a2 log | interface,info host2 link down |
| 23.646 | switch-a2 log | bridge,stp inter-pair:0  becomes Designated |
| 23.646 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.646 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.647 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.647 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.647 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.647 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 23.647 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.647 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 23.647 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.647 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.647 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.648 | switch-a2 log | interface,info host2 link up |
| 23.655 | switch-a2 log | bridge,stp host2:0  becomes Designated |
| 23.655 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.655 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.655 | switch-a2 log | bridge,stp host2:0  learning |
| 23.655 | switch-a2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.655 | switch-a2 log | bridge,stp host2:0  forwarding |
| 23.818 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.822 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:c5:62:03 → 52:54:00:31:fd:03; between 22.821 and 23.872 s |
| 23.962 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.134 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.134 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.134 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.134 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 24.134 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 24.135 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.135 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 24.135 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 24.135 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 24.165 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 24.165 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.166 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.166 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.166 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 24.166 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 24.211 | host1-via-secondaries-to-host2 | 219 pings lost at one ping every 100 ms, traffic stopped for at least 22.672 s, request absent at destination; lost requests seen at host1:eth1 0 of 219, host1:eth2 219 of 219, host2:eth1 0 of 219, host2:eth2 0 of 219, switch-b1:eth2 0 of 219, switch-b2:eth2 0 of 219 |
| 24.555 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 24.555 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 24.822 | host2 eth2 | eligible no → yes; between 23.821 and 24.869 s |
| 26.132 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.132 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.132 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.132 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.132 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.132 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 26.163 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.192 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.192 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.817 | recovery | full lab state after reboot of switch-a2: pass |
| 28.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 28.133 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.133 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.132 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 30.133 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.133 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.133 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 32.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.133 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 34.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.133 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.134 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.134 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 36.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.133 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 38.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.133 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.133 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.133 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 40.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.134 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.134 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.134 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.134 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.134 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.817 | step | Reboot recovery |
| 44.134 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.134 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.134 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 44.135 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.135 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.818 | state | MLAG-state sampling stopped |
| 45.818 | state | host-bond sampling stopped |
| 45.818 | steps | last step ended |
| 46.130 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.131 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.131 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.131 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.131 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.938 | state | check after the steps: pass |
| 46.938 | state | All four switches run RouterOS 7.26rc4. pass |
| 46.938 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.938 | state | All four switches run RSTP. pass |
| 46.938 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.938 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.938 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 46.938 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 46.938 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.938 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.938 | streams | measurement ended; captures wait for final replies |
| 47.451 | stopped | captures and streams stopped |
| 47.488 | switch-a1 log | script,info networka reboot-a-secondary end |
| 47.518 | switch-a2 log | script,info networka reboot-a-secondary end |
| 47.554 | switch-b1 log | script,info networka reboot-a-secondary end |
| 47.592 | switch-b2 log | script,info networka reboot-a-secondary end |
| 47.595 | switch log | marker 'networka reboot-a-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
