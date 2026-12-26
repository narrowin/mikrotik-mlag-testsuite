# FAIL — reboot-a-primary

Reboot switch-a1 in its checked MLAG primary role of pair A and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-a1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a1 | host1:bond0 → host2:bond0 | 5 s | 143 at one ping every 100 ms | 14.768 to 14.976 s | fail |
| Reboot switch-a1 | host2:bond0 → host1:bond0 | 5 s | 143 at one ping every 100 ms | 14.768 to 14.977 s | fail |
| Reboot switch-a1 | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-secondaries → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch-a1

Reboot switch-a1 · pass

- Uptime before dispatch was 104 s. The switch reported 5 s at +8.38903 s.
- Full lab state was pass at +17.756 s, against a 60 s limit.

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
- switch-a1:eth1 · 195 frames (95 from 52:54:00:d2:83:01, 100 from 52:54:00:eb:07:01), most in 10 s: 83, from 23.7443 s (Reboot switch-a1), most in 1 s: 38 · pass.
- switch-a2:eth1 · 195 frames (95 from 52:54:00:d2:83:01, 100 from 52:54:00:eb:07:01), most in 10 s: 83, from 23.7443 s (Reboot switch-a1), most in 1 s: 38 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 284 frames (142 from 52:54:00:96:77:01, 142 from 52:54:00:c2:52:01), most in 10 s: 88, from 14.0527 s (Reboot switch-a1), most in 1 s: 24 · pass.
- switch-b2:eth1 · 284 frames (142 from 52:54:00:96:77:01, 142 from 52:54:00:c2:52:01), most in 10 s: 88, from 14.0527 s (Reboot switch-a1), most in 1 s: 24 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 41 samples, 2 unreachable, longest interval 5.00884 s.
- switch-a2 · 46 samples, 0 unreachable, longest interval 1.00158 s.
- switch-b1 · 46 samples, 0 unreachable, longest interval 1.00105 s.
- switch-b2 · 46 samples, 0 unreachable, longest interval 1.002 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a1**: first state other than connected: switch-a2 connecting at 8.854 s; first unreachable sample: switch-a1 at 8.853 s; traffic back: host1-to-host2 at 23.703 s, host2-to-host1 at 23.711 s, host1-via-secondaries-to-host2 no outage; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b2 connected, switch-b1 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.148 | 3.853 | 211 | 159 |
| switch-a1 | ether2 | -0.148 | 3.853 | 100 | 24 |
| switch-a1 | ether3 | -0.148 | 3.853 | 167 | 86 |
| switch-a1 | ether4 | -0.148 | 3.853 | 86 | 162 |
| switch-a1 | host2 | -0.148 | 3.853 | 86 | 162 |
| switch-a1 | inter-pair | -0.148 | 3.853 | 167 | 86 |
| switch-a1 | mgmt | -0.148 | 3.853 | 211 | 159 |
| switch-a2 | ether1 | -0.147 | 3.853 | 292 | 226 |
| switch-a2 | ether2 | -0.147 | 3.853 | 30 | 98 |
| switch-a2 | ether3 | -0.147 | 3.853 | 76 | 76 |
| switch-a2 | ether4 | -0.147 | 3.853 | 76 | 77 |
| switch-a2 | host2 | -0.147 | 3.853 | 76 | 77 |
| switch-a2 | inter-pair | -0.147 | 3.853 | 76 | 76 |
| switch-a2 | mgmt | -0.147 | 3.853 | 292 | 226 |
| switch-b1 | ether1 | -0.146 | 3.855 | 260 | 184 |
| switch-b1 | ether2 | -0.146 | 3.855 | 82 | 26 |
| switch-b1 | ether3 | -0.146 | 3.855 | 83 | 143 |
| switch-b1 | ether4 | -0.146 | 3.855 | 139 | 83 |
| switch-b1 | host1 | -0.146 | 3.855 | 139 | 83 |
| switch-b1 | inter-pair | -0.146 | 3.855 | 83 | 143 |
| switch-b1 | mgmt | -0.146 | 3.855 | 259 | 183 |
| switch-b2 | ether1 | -0.146 | 3.854 | 310 | 227 |
| switch-b2 | ether2 | -0.146 | 3.854 | 33 | 109 |
| switch-b2 | ether3 | -0.146 | 3.854 | 76 | 76 |
| switch-b2 | ether4 | -0.146 | 3.854 | 76 | 77 |
| switch-b2 | host1 | -0.146 | 3.854 | 76 | 77 |
| switch-b2 | inter-pair | -0.146 | 3.854 | 76 | 76 |
| switch-b2 | mgmt | -0.146 | 3.854 | 310 | 227 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.853 | 7.853 | 34 | 29 |
| switch-a1 | ether2 | 3.853 | 7.853 | 88 | 10 |
| switch-a1 | ether3 | 3.853 | 7.853 | 158 | 80 |
| switch-a1 | ether4 | 3.853 | 7.853 | 80 | 157 |
| switch-a1 | host2 | 3.853 | 7.853 | 80 | 157 |
| switch-a1 | inter-pair | 3.853 | 7.853 | 158 | 80 |
| switch-a1 | mgmt | 3.853 | 7.853 | 34 | 29 |
| switch-a2 | ether1 | 3.853 | 7.854 | 28 | 26 |
| switch-a2 | ether2 | 3.853 | 7.854 | 10 | 90 |
| switch-a2 | ether3 | 3.853 | 7.854 | 42 | 42 |
| switch-a2 | ether4 | 3.853 | 7.854 | 43 | 42 |
| switch-a2 | host2 | 3.853 | 7.854 | 43 | 42 |
| switch-a2 | inter-pair | 3.853 | 7.854 | 42 | 42 |
| switch-a2 | mgmt | 3.853 | 7.854 | 28 | 26 |
| switch-b1 | ether1 | 3.855 | 7.855 | 34 | 29 |
| switch-b1 | ether2 | 3.855 | 7.855 | 90 | 11 |
| switch-b1 | ether3 | 3.855 | 7.855 | 82 | 161 |
| switch-b1 | ether4 | 3.855 | 7.855 | 159 | 83 |
| switch-b1 | host1 | 3.855 | 7.855 | 159 | 83 |
| switch-b1 | inter-pair | 3.855 | 7.855 | 82 | 161 |
| switch-b1 | mgmt | 3.855 | 7.855 | 34 | 29 |
| switch-b2 | ether1 | 3.854 | 7.855 | 33 | 28 |
| switch-b2 | ether2 | 3.854 | 7.855 | 11 | 89 |
| switch-b2 | ether3 | 3.854 | 7.855 | 41 | 42 |
| switch-b2 | ether4 | 3.854 | 7.855 | 41 | 42 |
| switch-b2 | host1 | 3.854 | 7.855 | 41 | 42 |
| switch-b2 | inter-pair | 3.854 | 7.855 | 41 | 42 |
| switch-b2 | mgmt | 3.854 | 7.855 | 33 | 28 |

**Reboot switch-a1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.853 | 42.101 | 470 | 345 |
| switch-a1 | ether2 | 7.853 | 42.101 | 410 | 58 |
| switch-a1 | ether3 | 7.853 | 42.101 | 736 | 478 |
| switch-a1 | ether4 | 7.853 | 42.101 | 420 | 874 |
| switch-a1 | bridge | 7.853 | 42.101 | 10 | 0 |
| switch-a1 | host2 | 7.853 | 42.101 | 420 | 874 |
| switch-a1 | inter-pair | 7.853 | 42.101 | 736 | 478 |
| switch-a1 | lo | 7.853 | 42.101 | 1 | 1 |
| switch-a1 | mgmt | 7.853 | 42.101 | 444 | 325 |
| switch-a2 | ether1 | 7.854 | 41.859 | 421 | 337 |
| switch-a2 | ether2 | 7.854 | 41.859 | 63 | 438 |
| switch-a2 | ether3 | 7.854 | 41.859 | 581 | 363 |
| switch-a2 | ether4 | 7.854 | 41.859 | 368 | 567 |
| switch-a2 | bridge | 7.854 | 41.859 | 4 | 0 |
| switch-a2 | host2 | 7.854 | 41.859 | 368 | 567 |
| switch-a2 | inter-pair | 7.854 | 41.859 | 581 | 363 |
| switch-a2 | lo | 7.854 | 41.859 | 1 | 1 |
| switch-a2 | mgmt | 7.854 | 41.859 | 422 | 335 |
| switch-b1 | ether1 | 7.855 | 41.864 | 457 | 343 |
| switch-b1 | ether2 | 7.855 | 41.864 | 514 | 260 |
| switch-b1 | ether3 | 7.855 | 41.864 | 578 | 825 |
| switch-b1 | ether4 | 7.855 | 41.864 | 818 | 633 |
| switch-b1 | host1 | 7.855 | 41.864 | 818 | 633 |
| switch-b1 | inter-pair | 7.855 | 41.864 | 578 | 825 |
| switch-b1 | lo | 7.855 | 41.864 | 1 | 1 |
| switch-b1 | mgmt | 7.855 | 41.864 | 458 | 341 |
| switch-b2 | ether1 | 7.855 | 41.861 | 449 | 340 |
| switch-b2 | ether2 | 7.855 | 41.861 | 257 | 492 |
| switch-b2 | ether3 | 7.855 | 41.861 | 363 | 581 |
| switch-b2 | ether4 | 7.855 | 41.861 | 574 | 359 |
| switch-b2 | host1 | 7.855 | 41.861 | 574 | 359 |
| switch-b2 | inter-pair | 7.855 | 41.861 | 363 | 581 |
| switch-b2 | lo | 7.855 | 41.861 | 1 | 1 |
| switch-b2 | mgmt | 7.855 | 41.861 | 450 | 338 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 42.101 | 45.101 | 26 | 23 |
| switch-a1 | ether2 | 42.101 | 45.101 | 64 | 8 |
| switch-a1 | ether3 | 42.101 | 45.101 | 116 | 59 |
| switch-a1 | ether4 | 42.101 | 45.101 | 59 | 115 |
| switch-a1 | host2 | 42.101 | 45.101 | 59 | 115 |
| switch-a1 | inter-pair | 42.101 | 45.101 | 116 | 59 |
| switch-a1 | mgmt | 42.101 | 45.101 | 26 | 23 |
| switch-a2 | ether1 | 41.859 | 44.859 | 25 | 24 |
| switch-a2 | ether2 | 41.859 | 44.859 | 8 | 64 |
| switch-a2 | ether3 | 41.859 | 44.859 | 32 | 32 |
| switch-a2 | ether4 | 41.859 | 44.859 | 32 | 32 |
| switch-a2 | host2 | 41.859 | 44.859 | 32 | 32 |
| switch-a2 | inter-pair | 41.859 | 44.859 | 32 | 32 |
| switch-a2 | mgmt | 41.859 | 44.859 | 25 | 24 |
| switch-b1 | ether1 | 41.864 | 44.864 | 28 | 22 |
| switch-b1 | ether2 | 41.864 | 44.864 | 65 | 7 |
| switch-b1 | ether3 | 41.864 | 44.864 | 61 | 120 |
| switch-b1 | ether4 | 41.864 | 44.864 | 119 | 60 |
| switch-b1 | host1 | 41.864 | 44.864 | 119 | 60 |
| switch-b1 | inter-pair | 41.864 | 44.864 | 61 | 120 |
| switch-b1 | mgmt | 41.864 | 44.864 | 28 | 22 |
| switch-b2 | ether1 | 41.861 | 44.861 | 26 | 22 |
| switch-b2 | ether2 | 41.861 | 44.861 | 7 | 65 |
| switch-b2 | ether3 | 41.861 | 44.861 | 32 | 31 |
| switch-b2 | ether4 | 41.861 | 44.861 | 32 | 32 |
| switch-b2 | host1 | 41.861 | 44.861 | 32 | 32 |
| switch-b2 | inter-pair | 41.861 | 44.861 | 32 | 31 |
| switch-b2 | mgmt | 41.861 | 44.861 | 26 | 22 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 46 samples, 0 unreachable, longest interval 1.00439 s.
- host2 · 46 samples, 0 unreachable, longest interval 1.0032 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.146 | 3.854 | 80 | 156 |
| host1 | eth2 | -0.146 | 3.854 | 42 | 42 |
| host2 | eth1 | -0.145 | 3.862 | 156 | 80 |
| host2 | eth2 | -0.145 | 3.862 | 42 | 42 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.854 | 7.854 | 82 | 157 |
| host1 | eth2 | 3.854 | 7.854 | 43 | 42 |
| host2 | eth1 | 3.862 | 7.863 | 161 | 82 |
| host2 | eth2 | 3.862 | 7.863 | 43 | 42 |

**Reboot switch-a1**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.854 | 41.868 | 615 | 783 |
| host1 | eth2 | 7.854 | 41.868 | 360 | 574 |
| host2 | eth1 | 7.863 | 41.868 | 991 | 448 |
| host2 | eth2 | 7.863 | 41.868 | 567 | 368 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 41.868 | 44.869 | 58 | 115 |
| host1 | eth2 | 41.868 | 44.869 | 30 | 35 |
| host2 | eth1 | 41.868 | 44.868 | 115 | 59 |
| host2 | eth2 | 41.868 | 44.868 | 30 | 36 |

## Flood check

**pass**
- host2:bond0 → 10.110.0.255 · 447 frames at one every 100 ms, 0 returned to the sender, 44 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 448 frames at one every 100 ms, 0 returned to the sender, 45 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.707444 to 47.04 s, switch-a2 -0.663792 to 47.0765 s, switch-b1 -0.638972 to 47.1107 s, switch-b2 -0.596042 to 47.1403 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.501 | test | reboot-a-primary started in lab two-pair-rstp |
| -0.734 | state | lab state before the test, try 1: pass |
| -0.707 | switch-a1 log | script,info networka reboot-a-primary start |
| -0.664 | switch-a2 log | script,info networka reboot-a-primary start |
| -0.639 | switch-b1 log | script,info networka reboot-a-primary start |
| -0.627 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.627 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.627 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.627 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.627 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.596 | switch-b2 log | script,info networka reboot-a-primary start |
| -0.593 | switch log | marker 'networka reboot-a-primary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.163 | state | check before the steps: pass |
| -0.163 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.163 | state | All four switches run RSTP. pass |
| -0.163 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.163 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.163 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| -0.163 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.163 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.148 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.148 | state | watching host bonds on host1, host2 |
| -0.148 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.147 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.146 | host1 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c2:52:03 |
| -0.146 | host1 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:c2:52:03 |
| -0.146 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.146 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.145 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:eb:07:03 |
| -0.145 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:eb:07:03 |
| -0.117 | capture | started at host1:bond0 |
| -0.117 | capture | started at host1:eth1 |
| -0.117 | capture | started at host1:eth2 |
| -0.117 | capture | started at host1:via-secondaries |
| -0.115 | capture | started at host2:eth1 |
| -0.115 | capture | started at switch-a1:eth1 |
| -0.065 | capture | started at host2:bond0 |
| -0.065 | capture | started at host2:eth2 |
| -0.065 | capture | started at switch-a2:eth1 |
| -0.065 | capture | started at switch-b1:eth1 |
| -0.064 | capture | started at switch-b1:eth2 |
| -0.064 | capture | started at switch-b2:eth1 |
| -0.064 | capture | started at switch-b2:eth2 |
| -0.010 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.007 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.368 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.369 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.369 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 1.369 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.369 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.370 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.370 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.370 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.370 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.370 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 4.612 | quiet window | clean |
| 4.612 | step | Baseline |
| 5.369 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.369 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.369 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 5.369 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.369 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.369 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.369 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.369 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.370 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.370 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.612 | step | Reboot switch-a1 |
| 8.698 | reboot | dispatching the reboot to switch-a1 |
| 8.740 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.740 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.740 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.740 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 8.740 | switch-a2 log | bridge,warning "bridge" peer rebooted |
| 8.740 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.740 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.740 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.741 | switch-a1 log | bridge,warning "bridge" peer disconnected |
| 8.741 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.741 | reboot | switch-a1 command returned: accepted |
| 8.853 | switch-a1 MLAG | unreachable: Device did not acknowledge the command |
| 8.854 | switch-a2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.935 | host1-to-host2 | 143 pings lost at one ping every 100 ms, traffic stopped for 14.768 to 14.976 s, request absent at destination; lost requests seen at host1:eth1 143 of 143, host1:eth2 0 of 143, host2:eth1 22 of 143, host2:eth2 0 of 143, switch-b1:eth2 111 of 143, switch-b2:eth2 0 of 143 |
| 8.943 | host2-to-host1 | 143 pings lost at one ping every 100 ms, traffic stopped for 14.768 to 14.977 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 0 of 143, host1:eth2 69 of 143, host2:eth1 74 of 143, host2:eth2 69 of 143, switch-b1:eth2 0 of 143, switch-b2:eth2 69 of 143; lost replies seen at host1:eth1 69 of 143, host1:eth2 0 of 143, host2:eth1 22 of 143, host2:eth2 0 of 143, switch-b1:eth2 37 of 143, switch-b2:eth2 0 of 143 |
| 9.051 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.052 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.052 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 9.052 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.052 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.049 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.049 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.049 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.049 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.049 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 11.863 | host2 eth1 | eligible yes → no; between 10.862 and 11.928 s |
| 13.050 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.050 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 13.050 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.050 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.050 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 14.862 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.863 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:eb:07:03 → 00:00:00:00:00:00; between 13.863 and 14.911 s |
| 15.050 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.050 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.050 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.050 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.050 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.737 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.737 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.737 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 15.737 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.738 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.738 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.738 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 15.739 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.739 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.739 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.739 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 15.739 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.739 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 15.739 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 15.739 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 15.739 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 15.739 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 15.740 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 15.740 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 16.599 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.864 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:eb:07:03; between 15.863 and 16.929 s |
| 17.056 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.056 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.056 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 17.056 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.057 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 17.597 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.598 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.598 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 17.668 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.668 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.668 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 17.668 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.668 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.668 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 17.668 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 18.521 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.521 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 18.601 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 18.601 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 18.663 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 19.051 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.052 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.052 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 19.052 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.052 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 19.334 | recovery | full lab state after reboot of switch-a1: fail |
| 19.663 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.051 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.051 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.051 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 21.052 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.052 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 21.534 | switch-a1 log | bridge,warning "bridge" peer link down |
| 21.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.051 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.051 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.051 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.052 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.052 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.664 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.745 | switch-a1 log | bridge,stp ether2:0  learning |
| 23.746 | switch-a2 log | bridge,stp ether2:0  learning |
| 23.746 | switch-a1 log | bridge,stp ether2:0  forwarding |
| 23.746 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.746 | switch-a2 log | bridge,stp ether2:0  forwarding |
| 23.746 | switch-a2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.746 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.746 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.746 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.746 | switch-a2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.746 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.746 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.746 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.747 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.747 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.747 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.747 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.747 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.747 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.747 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.747 | switch-b2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.753 | switch-a1 log | interface,info inter-pair link down |
| 23.753 | switch-a1 log | interface,info inter-pair link up |
| 23.758 | switch-a1 log | interface,info host2 link down |
| 23.759 | switch-a1 log | interface,info host2 link up |
| 23.760 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.760 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.761 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.761 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.765 | switch-a1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.767 | switch-a1 log | bridge,stp inter-pair:0  becomes Designated |
| 23.767 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.767 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.767 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.767 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.767 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.767 | switch-b1 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.768 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.768 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.768 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.768 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.768 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.769 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.769 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.769 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.769 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.769 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.769 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 23.769 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.769 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.769 | switch-a1 log | bridge,stp inter-pair:0  learning |
| 23.769 | switch-a1 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 23.769 | switch-a1 log | bridge,stp inter-pair:0  forwarding |
| 23.770 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.770 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.770 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.770 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.770 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.770 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.770 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.772 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.772 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.772 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.772 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.774 | switch-a1 log | bridge,stp host2:0  becomes Designated |
| 23.774 | switch-a1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.774 | switch-a1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.774 | switch-a1 log | bridge,stp host2:0  learning |
| 23.774 | switch-a1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.774 | switch-a1 log | bridge,stp host2:0  forwarding |
| 23.857 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.865 | host2 eth1 | eligible no → yes; between 22.864 and 23.911 s |
| 24.099 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.605 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.605 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.605 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.605 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.606 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.606 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.606 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 25.666 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.666 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.666 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.666 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 25.666 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.666 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.666 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 26.052 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.052 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.454 | recovery | full lab state after reboot of switch-a1: pass |
| 26.526 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.526 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.607 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.607 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.664 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 26.664 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.665 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.665 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.665 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.665 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.665 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.665 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.666 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.666 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.664 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.664 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.664 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.665 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.665 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.665 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.665 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.665 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.665 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.665 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.665 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.665 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.665 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.665 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.665 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.665 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.665 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.667 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.667 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.667 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.667 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.667 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.666 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.666 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.666 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.666 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.666 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 42.454 | step | Reboot recovery |
| 43.660 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.660 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.660 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.661 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.661 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.455 | state | MLAG-state sampling stopped |
| 45.455 | state | host-bond sampling stopped |
| 45.456 | steps | last step ended |
| 45.665 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.666 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.666 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.666 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.666 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.500 | state | check after the steps: pass |
| 46.500 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 46.500 | state | All four switches run RSTP. pass |
| 46.500 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 46.500 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 46.500 | state | The inter-pair bond runs with lacp-strict=no on all four switches. pass |
| 46.500 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 46.500 | state | Both cables of every host are eligible in its LACP bond. pass |
| 46.500 | streams | measurement ended; captures wait for final replies |
| 47.015 | stopped | captures and streams stopped |
| 47.040 | switch-a1 log | script,info networka reboot-a-primary end |
| 47.077 | switch-a2 log | script,info networka reboot-a-primary end |
| 47.111 | switch-b1 log | script,info networka reboot-a-primary end |
| 47.140 | switch-b2 log | script,info networka reboot-a-primary end |
| 47.145 | switch log | marker 'networka reboot-a-primary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
