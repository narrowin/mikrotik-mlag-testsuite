# ERROR — reboot-b-secondary

Reboot switch-b2 in its checked MLAG secondary role of pair B and measure two streams through the MLAG primaries and one through the MLAG secondaries, with their paths proven first.

- Step Reboot switch-b2 is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:bond0 → host2:bond0 | 5 s | 1 at one ping every 100 ms | 0 to 0.208992 s | pass |
| Reboot switch-b2 | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-b2 | host1:via-secondaries → host2:bond0 | 5 s | 68 at one ping every 100 ms | 4.88899 to 5.096 s | error |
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

## Reboot of switch-b2

Reboot switch-b2 · pass

- Uptime before dispatch was 59 s. The switch reported 5 s at +9.18252 s.
- Full lab state was pass at +19.0486 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at host1:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at host1:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at switch-a1:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host1:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at switch-a2:eth2 · 38 of 38 delivered pings.
- host1-via-secondaries-to-host2 replies at host2:eth2 · 38 of 38 delivered pings.

## Frame-rate check · pair-a-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-a1:eth1 · 250 frames (125 from 52:54:00:5a:f7:01, 125 from 52:54:00:c8:4a:01), most in 10 s: 76, from 15.2114 s (Reboot switch-b2), most in 1 s: 20 · pass.
- switch-a2:eth1 · 250 frames (125 from 52:54:00:5a:f7:01, 125 from 52:54:00:c8:4a:01), most in 10 s: 76, from 15.2114 s (Reboot switch-b2), most in 1 s: 20 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 221 frames (109 from 52:54:00:01:82:01, 112 from 52:54:00:b5:e2:01), most in 10 s: 90, from 23.0043 s (Reboot switch-b2), most in 1 s: 45 · pass.
- switch-b2:eth1 · 221 frames (109 from 52:54:00:01:82:01, 112 from 52:54:00:b5:e2:01), most in 10 s: 90, from 23.0043 s (Reboot switch-b2), most in 1 s: 45 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 47 samples, 0 unreachable, longest interval 1.00016 s.
- switch-a2 · 47 samples, 0 unreachable, longest interval 1.00022 s.
- switch-b1 · 47 samples, 0 unreachable, longest interval 1.00026 s.
- switch-b2 · 41 samples, 2 unreachable, longest interval 5.01514 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-b2**: first state other than connected: switch-b1 connecting at 8.777 s; first unreachable sample: switch-b2 at 8.778 s; traffic back: host1-to-host2 at 23.499 s, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 23.404 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.224 | 3.776 | 245 | 184 |
| switch-a1 | ether2 | -0.224 | 3.776 | 33 | 30 |
| switch-a1 | ether3 | -0.224 | 3.776 | 97 | 89 |
| switch-a1 | ether4 | -0.224 | 3.776 | 94 | 85 |
| switch-a1 | host2 | -0.224 | 3.776 | 94 | 85 |
| switch-a1 | inter-pair | -0.224 | 3.776 | 97 | 89 |
| switch-a1 | lo | -0.224 | 3.776 | 1 | 1 |
| switch-a1 | mgmt | -0.224 | 3.776 | 247 | 180 |
| switch-a2 | ether1 | -0.224 | 3.776 | 230 | 178 |
| switch-a2 | ether2 | -0.224 | 3.776 | 30 | 33 |
| switch-a2 | ether3 | -0.224 | 3.776 | 50 | 55 |
| switch-a2 | ether4 | -0.224 | 3.776 | 54 | 47 |
| switch-a2 | host2 | -0.224 | 3.776 | 54 | 47 |
| switch-a2 | inter-pair | -0.224 | 3.776 | 50 | 55 |
| switch-a2 | lo | -0.224 | 3.776 | 1 | 1 |
| switch-a2 | mgmt | -0.224 | 3.776 | 233 | 174 |
| switch-b1 | ether1 | -0.224 | 3.776 | 250 | 176 |
| switch-b1 | ether2 | -0.224 | 3.776 | 33 | 28 |
| switch-b1 | ether3 | -0.224 | 3.776 | 88 | 94 |
| switch-b1 | ether4 | -0.224 | 3.776 | 91 | 86 |
| switch-b1 | host1 | -0.224 | 3.776 | 91 | 86 |
| switch-b1 | inter-pair | -0.224 | 3.776 | 88 | 94 |
| switch-b1 | lo | -0.224 | 3.776 | 1 | 1 |
| switch-b1 | mgmt | -0.224 | 3.776 | 252 | 176 |
| switch-b2 | ether1 | -0.224 | 3.777 | 214 | 166 |
| switch-b2 | ether2 | -0.224 | 3.777 | 28 | 33 |
| switch-b2 | ether3 | -0.224 | 3.777 | 54 | 48 |
| switch-b2 | ether4 | -0.224 | 3.777 | 53 | 45 |
| switch-b2 | host1 | -0.224 | 3.777 | 53 | 45 |
| switch-b2 | inter-pair | -0.224 | 3.777 | 54 | 48 |
| switch-b2 | lo | -0.224 | 3.777 | 1 | 1 |
| switch-b2 | mgmt | -0.224 | 3.777 | 216 | 166 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.776 | 7.776 | 30 | 27 |
| switch-a1 | ether2 | 3.776 | 7.776 | 11 | 8 |
| switch-a1 | ether3 | 3.776 | 7.776 | 84 | 82 |
| switch-a1 | ether4 | 3.776 | 7.776 | 82 | 81 |
| switch-a1 | host2 | 3.776 | 7.776 | 82 | 81 |
| switch-a1 | inter-pair | 3.776 | 7.776 | 84 | 82 |
| switch-a1 | mgmt | 3.776 | 7.776 | 30 | 27 |
| switch-a2 | ether1 | 3.776 | 7.777 | 29 | 26 |
| switch-a2 | ether2 | 3.776 | 7.777 | 8 | 11 |
| switch-a2 | ether3 | 3.776 | 7.777 | 42 | 41 |
| switch-a2 | ether4 | 3.776 | 7.777 | 42 | 42 |
| switch-a2 | host2 | 3.776 | 7.777 | 42 | 42 |
| switch-a2 | inter-pair | 3.776 | 7.777 | 42 | 41 |
| switch-a2 | mgmt | 3.776 | 7.777 | 29 | 26 |
| switch-b1 | ether1 | 3.776 | 7.777 | 34 | 28 |
| switch-b1 | ether2 | 3.776 | 7.777 | 14 | 11 |
| switch-b1 | ether3 | 3.776 | 7.777 | 82 | 84 |
| switch-b1 | ether4 | 3.776 | 7.777 | 81 | 82 |
| switch-b1 | host1 | 3.776 | 7.777 | 81 | 82 |
| switch-b1 | inter-pair | 3.776 | 7.777 | 82 | 84 |
| switch-b1 | mgmt | 3.776 | 7.777 | 34 | 28 |
| switch-b2 | ether1 | 3.777 | 7.778 | 26 | 22 |
| switch-b2 | ether2 | 3.777 | 7.778 | 8 | 10 |
| switch-b2 | ether3 | 3.777 | 7.778 | 31 | 32 |
| switch-b2 | ether4 | 3.777 | 7.778 | 31 | 32 |
| switch-b2 | host1 | 3.777 | 7.778 | 31 | 32 |
| switch-b2 | inter-pair | 3.777 | 7.778 | 31 | 32 |
| switch-b2 | mgmt | 3.777 | 7.778 | 26 | 22 |

**Reboot switch-b2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.776 | 42.780 | 436 | 332 |
| switch-a1 | ether2 | 7.776 | 42.780 | 106 | 182 |
| switch-a1 | ether3 | 7.776 | 42.780 | 807 | 838 |
| switch-a1 | ether4 | 7.776 | 42.780 | 839 | 708 |
| switch-a1 | host2 | 7.776 | 42.780 | 839 | 708 |
| switch-a1 | inter-pair | 7.776 | 42.780 | 807 | 838 |
| switch-a1 | lo | 7.776 | 42.780 | 1 | 1 |
| switch-a1 | mgmt | 7.776 | 42.780 | 437 | 330 |
| switch-a2 | ether1 | 7.777 | 42.780 | 418 | 346 |
| switch-a2 | ether2 | 7.777 | 42.780 | 182 | 106 |
| switch-a2 | ether3 | 7.777 | 42.780 | 271 | 227 |
| switch-a2 | ether4 | 7.777 | 42.780 | 231 | 348 |
| switch-a2 | host2 | 7.777 | 42.780 | 231 | 348 |
| switch-a2 | inter-pair | 7.777 | 42.780 | 271 | 227 |
| switch-a2 | lo | 7.777 | 42.780 | 1 | 1 |
| switch-a2 | mgmt | 7.777 | 42.780 | 418 | 344 |
| switch-b1 | ether1 | 7.777 | 42.781 | 450 | 339 |
| switch-b1 | ether2 | 7.777 | 42.781 | 82 | 87 |
| switch-b1 | ether3 | 7.777 | 42.781 | 838 | 807 |
| switch-b1 | ether4 | 7.777 | 42.781 | 795 | 834 |
| switch-b1 | bridge | 7.777 | 42.781 | 4 | 0 |
| switch-b1 | host1 | 7.777 | 42.781 | 795 | 834 |
| switch-b1 | inter-pair | 7.777 | 42.781 | 838 | 807 |
| switch-b1 | lo | 7.777 | 42.781 | 1 | 1 |
| switch-b1 | mgmt | 7.777 | 42.781 | 451 | 337 |
| switch-b2 | ether1 | 7.778 | 42.053 | 493 | 359 |
| switch-b2 | ether2 | 7.778 | 42.053 | 79 | 77 |
| switch-b2 | ether3 | 7.778 | 42.053 | 207 | 250 |
| switch-b2 | ether4 | 7.778 | 42.053 | 211 | 207 |
| switch-b2 | bridge | 7.778 | 42.053 | 9 | 0 |
| switch-b2 | host1 | 7.778 | 42.053 | 211 | 207 |
| switch-b2 | inter-pair | 7.778 | 42.053 | 207 | 250 |
| switch-b2 | lo | 7.778 | 42.053 | 1 | 1 |
| switch-b2 | mgmt | 7.778 | 42.053 | 465 | 339 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 42.780 | 45.780 | 28 | 20 |
| switch-a1 | ether2 | 42.780 | 45.780 | 8 | 8 |
| switch-a1 | ether3 | 42.780 | 45.780 | 62 | 61 |
| switch-a1 | ether4 | 42.780 | 45.780 | 61 | 61 |
| switch-a1 | host2 | 42.780 | 45.780 | 61 | 61 |
| switch-a1 | inter-pair | 42.780 | 45.780 | 62 | 61 |
| switch-a1 | mgmt | 42.780 | 45.780 | 28 | 20 |
| switch-a2 | ether1 | 42.780 | 45.781 | 30 | 23 |
| switch-a2 | ether2 | 42.780 | 45.781 | 8 | 8 |
| switch-a2 | ether3 | 42.780 | 45.781 | 31 | 32 |
| switch-a2 | ether4 | 42.780 | 45.781 | 32 | 32 |
| switch-a2 | host2 | 42.780 | 45.781 | 32 | 32 |
| switch-a2 | inter-pair | 42.780 | 45.781 | 31 | 32 |
| switch-a2 | mgmt | 42.780 | 45.781 | 30 | 23 |
| switch-b1 | ether1 | 42.781 | 45.781 | 32 | 20 |
| switch-b1 | ether2 | 42.781 | 45.781 | 9 | 9 |
| switch-b1 | ether3 | 42.781 | 45.781 | 61 | 62 |
| switch-b1 | ether4 | 42.781 | 45.781 | 61 | 61 |
| switch-b1 | host1 | 42.781 | 45.781 | 61 | 61 |
| switch-b1 | inter-pair | 42.781 | 45.781 | 61 | 62 |
| switch-b1 | mgmt | 42.781 | 45.781 | 32 | 20 |
| switch-b2 | ether1 | 42.053 | 45.053 | 26 | 23 |
| switch-b2 | ether2 | 42.053 | 45.053 | 8 | 8 |
| switch-b2 | ether3 | 42.053 | 45.053 | 31 | 31 |
| switch-b2 | ether4 | 42.053 | 45.053 | 31 | 31 |
| switch-b2 | host1 | 42.053 | 45.053 | 31 | 31 |
| switch-b2 | inter-pair | 42.053 | 45.053 | 31 | 31 |
| switch-b2 | mgmt | 42.053 | 45.053 | 26 | 23 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 47 samples, 0 unreachable, longest interval 1.00133 s.
- host2 · 47 samples, 0 unreachable, longest interval 1.00036 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.223 | 3.779 | 78 | 82 |
| host1 | eth2 | -0.223 | 3.779 | 41 | 41 |
| host2 | eth1 | -0.223 | 3.777 | 78 | 80 |
| host2 | eth2 | -0.223 | 3.777 | 41 | 41 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.779 | 7.779 | 84 | 83 |
| host1 | eth2 | 3.779 | 7.779 | 43 | 42 |
| host2 | eth1 | 3.777 | 7.778 | 83 | 84 |
| host2 | eth2 | 3.777 | 7.778 | 43 | 42 |

**Reboot switch-b2**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.779 | 42.785 | 832 | 793 |
| host1 | eth2 | 7.779 | 42.785 | 245 | 229 |
| host2 | eth1 | 7.778 | 42.782 | 706 | 837 |
| host2 | eth2 | 7.778 | 42.782 | 347 | 230 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 42.785 | 45.786 | 61 | 61 |
| host1 | eth2 | 42.785 | 45.786 | 32 | 37 |
| host2 | eth1 | 42.782 | 45.782 | 61 | 61 |
| host2 | eth2 | 42.782 | 45.782 | 32 | 36 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.844743 to 47.657 s, switch-a2 -0.820402 to 47.6918 s, switch-b1 -0.786423 to 47.734 s, switch-b2 -0.749502 to 47.7767 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.794 | test | reboot-b-secondary started in lab two-pair-rstp-strict-min-links-1 |
| -0.884 | state | lab state before the test, try 1: pass |
| -0.845 | switch-a1 log | script,info networka reboot-b-secondary start |
| -0.820 | switch-a2 log | script,info networka reboot-b-secondary start |
| -0.786 | switch-b1 log | script,info networka reboot-b-secondary start |
| -0.750 | switch-b2 log | script,info networka reboot-b-secondary start |
| -0.743 | switch log | marker 'networka reboot-b-secondary start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.602 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.601 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.601 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.601 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.601 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| -0.225 | state | check before the steps: pass |
| -0.225 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.225 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.225 | state | All four switches run RSTP. pass |
| -0.225 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| -0.225 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| -0.225 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.225 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.225 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.225 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.225 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.225 | state | watching host bonds on host1, host2 |
| -0.224 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.224 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.224 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.224 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.223 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:01:82:03 |
| -0.223 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:01:82:03 |
| -0.223 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5a:f7:03 |
| -0.223 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:5a:f7:03 |
| -0.060 | capture | started at host1:bond0 |
| -0.060 | capture | started at host1:eth1 |
| -0.060 | capture | started at host1:eth2 |
| -0.060 | capture | started at host1:via-secondaries |
| -0.060 | capture | started at host2:bond0 |
| -0.060 | capture | started at host2:eth1 |
| -0.059 | capture | started at host2:eth2 |
| -0.059 | capture | started at switch-a1:eth1 |
| -0.059 | capture | started at switch-a1:eth2 |
| -0.059 | capture | started at switch-a2:eth1 |
| -0.059 | capture | started at switch-a2:eth2 |
| -0.059 | capture | started at switch-b1:eth1 |
| -0.059 | capture | started at switch-b2:eth1 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.402 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.402 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.402 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 1.402 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.402 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.403 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.403 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.403 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.403 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.403 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 3.899 | quiet window | clean |
| 3.899 | step | Baseline |
| 5.412 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.412 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.412 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 5.413 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.413 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.412 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.413 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.413 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.413 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.413 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 7.899 | step | Reboot switch-b2 |
| 7.966 | reboot | dispatching the reboot to switch-b2 |
| 8.004 | switch-b1 log | bridge,warning "bridge" peer rebooted |
| 8.004 | switch-b1 log | bridge,warning "bridge" peer link down |
| 8.006 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.006 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.006 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.006 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 8.006 | switch-b2 log | bridge,warning "bridge" peer disconnected |
| 8.006 | switch-b2 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.006 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 8.006 | switch-b2 log | bridge,warning "bridge" peer link down |
| 8.010 | reboot | switch-b2 command returned: accepted |
| 8.219 | host1-via-secondaries-to-host2 | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.185 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 1 of 20, host1:eth2 19 of 20, host2:eth1 1 of 20, host2:eth2 0 of 20, switch-a1:eth2 1 of 20, switch-a2:eth2 0 of 20; lost replies seen at host1:eth1 0 of 20, host1:eth2 0 of 20, host2:eth1 0 of 20, host2:eth2 1 of 20, switch-a1:eth2 0 of 20, switch-a2:eth2 1 of 20 |
| 8.777 | switch-b1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.778 | switch-b2 MLAG | unreachable: Device did not acknowledge the command |
| 9.413 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.413 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.413 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 10.278 | switch-a2 log | interface,info inter-pair link down |
| 10.781 | host1 eth2 | eligible yes → no; between 9.780 and 10.835 s |
| 11.403 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.403 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.403 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 13.404 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.404 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.404 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 13.781 | host1 eth2 | aggregator 2 → 1, partner system 52:54:00:01:82:03 → 00:00:00:00:00:00; between 12.780 and 13.846 s |
| 14.793 | switch-b2 MLAG | mlag-state connecting, mlag-active-role — |
| 15.413 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.413 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.413 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 16.781 | host1 eth2 | partner system 00:00:00:00:00:00 → 52:54:00:b5:e2:03; between 15.781 and 16.828 s |
| 16.868 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 16.868 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 16.868 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 16.868 | switch-b2 log | bridge,stp host1:0  learning |
| 16.868 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 16.868 | switch-b2 log | bridge,stp host1:0  forwarding |
| 16.868 | switch-b2 log | interface,info lo link up |
| 16.868 | switch-b2 log | interface,info mgmt link up |
| 16.868 | switch-b2 log | interface,info host1 link up |
| 17.405 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.405 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.405 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 18.417 | switch-a2 log | interface,info inter-pair link up |
| 18.419 | switch-a2 log | bridge,stp inter-pair:0  becomes Designated |
| 18.419 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 18.419 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 18.420 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.420 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 18.420 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_LEARN |
| 18.420 | switch-a2 log | bridge,stp inter-pair:0  learning |
| 18.420 | switch-a2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_FORWARD |
| 18.421 | switch-a2 log | bridge,stp inter-pair:0  forwarding |
| 18.421 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 18.421 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 18.421 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 18.421 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 18.421 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 18.515 | host1-via-secondaries-to-host2 | 48 pings lost at one ping every 100 ms, traffic stopped for 4.889 to 5.096 s, reply absent at source, request absent at destination; lost requests seen at host1:eth1 44 of 48, host1:eth2 4 of 48, host2:eth1 44 of 48, host2:eth2 0 of 48, switch-a1:eth2 44 of 48, switch-a2:eth2 0 of 48; lost replies seen at host1:eth1 0 of 48, host1:eth2 0 of 48, host2:eth1 0 of 48, host2:eth2 44 of 48, switch-a1:eth2 0 of 48, switch-a2:eth2 44 of 48 |
| 19.412 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.412 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.412 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 19.552 | recovery | full lab state after reboot of switch-b2: fail |
| 21.222 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 21.222 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 21.422 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 21.422 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.423 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.423 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 21.614 | switch-b2 log | bridge,warning "bridge" peer link down |
| 23.005 | switch-b2 log | bridge,stp ether2:0  learning |
| 23.005 | switch-b1 log | bridge,stp ether2:0  learning |
| 23.005 | switch-b1 log | bridge,stp ether2:0  forwarding |
| 23.005 | switch-b2 log | bridge,stp ether2:0  forwarding |
| 23.005 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.005 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.008 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.008 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.008 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.008 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.009 | switch-b2 log | interface,info inter-pair link up |
| 23.014 | switch-b2 log | interface,info host1 link down |
| 23.015 | switch-b2 log | bridge,stp inter-pair:0  becomes Designated |
| 23.015 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_PROPOSE |
| 23.015 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition DESIGNATED\_SYNCED |
| 23.015 | switch-b2 log | interface,info host1 link up |
| 23.020 | switch-b2 log | bridge,stp host1:0  becomes Designated |
| 23.020 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 23.020 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 23.020 | switch-b2 log | bridge,stp host1:0  learning |
| 23.020 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 23.020 | switch-b2 log | bridge,stp host1:0  forwarding |
| 23.031 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.031 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.031 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.031 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.031 | switch-a1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.031 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.031 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 23.031 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.031 | switch-a2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.031 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.031 | switch-a2 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.032 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.032 | switch-a1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.051 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.415 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.416 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.416 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.416 | switch-b1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.416 | switch-b1 log | bridge,stp,debug ether2:0  fdb flush |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 23.416 | switch-b2 log | bridge,stp inter-pair:0  becomes Root |
| 23.416 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_SYNCED |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_AGREED |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOT |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_LEARN |
| 23.416 | switch-b2 log | bridge,stp inter-pair:0  learning |
| 23.416 | switch-b2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_RETIRED |
| 23.416 | switch-b2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition ROOT\_FORWARD |
| 23.416 | switch-b2 log | bridge,stp inter-pair:0  forwarding |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  role transition REROOTED |
| 23.416 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE start |
| 23.416 | switch-b2 log | bridge,stp,debug ether2:0  fdb flush |
| 23.417 | switch-b1 log | bridge,stp,debug inter-pair:0  fdb flush |
| 23.499 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.209 s, request absent at destination; lost requests seen at host1:eth1 1 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 0 of 1, switch-a1:eth2 0 of 1, switch-a2:eth2 0 of 1 |
| 23.779 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| 23.782 | host1 eth2 | aggregator 1 → 2, eligible no → yes, partner system 52:54:00:b5:e2:03 → 52:54:00:01:82:03; between 22.782 and 23.847 s |
| 25.032 | switch-b1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.032 | switch-b1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.032 | switch-b1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.033 | switch-a1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.033 | switch-a1 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.033 | switch-a2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x2000:020000210011 cistEpc: 20000 cistRegionalRootId: 0x4000:020000210012 portId: 0x8415 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.033 | switch-a2 log | bridge,stp,debug inter-pair:0  rcv info InferiorRootAlternate |
| 25.222 | switch-a2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.222 | switch-a2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.414 | switch-a1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.414 | switch-a1 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.414 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.414 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.414 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.414 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.414 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 25.795 | switch-b2 log | bridge,stp,debug inter-pair:0  TCHANGE over |
| 25.795 | switch-b2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.015 | recovery | full lab state after reboot of switch-b2: pass |
| 27.433 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.433 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.433 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 27.434 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.434 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.435 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 29.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.434 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.434 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.434 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 31.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.436 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.436 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.436 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 33.436 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.436 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.437 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.438 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.438 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 35.438 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.438 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.434 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 37.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.435 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 39.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.435 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 41.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.015 | step | Reboot recovery |
| 43.435 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 43.436 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.436 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.435 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 45.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 46.016 | state | MLAG-state sampling stopped |
| 46.016 | state | host-bond sampling stopped |
| 46.016 | steps | last step ended |
| 47.104 | state | check after the steps: pass |
| 47.104 | state | All four switches run RouterOS 7.26rc4. pass |
| 47.104 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 47.104 | state | All four switches run RSTP. pass |
| 47.104 | state | Pair A is the RSTP root bridge with switch-a1's bridge ID, and pair B reaches it through the inter-pair bond. pass |
| 47.104 | state | Every bridge port of the four switches forwards, and the host ports are edge ports. pass |
| 47.104 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 47.104 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 47.104 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 47.104 | state | Both cables of every host are eligible in its LACP bond. pass |
| 47.104 | streams | measurement ended; captures wait for final replies |
| 47.435 | switch-a1 log | bridge,stp,debug inter-pair tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.435 | switch-b1 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.435 | switch-b1 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 47.435 | switch-b2 log | bridge,stp,debug inter-pair rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x2000:020000210011 cistEpc: 0 cistRegionalRootId: 0x2000:020000210011 portId: 0x840b messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.435 | switch-b2 log | bridge,stp,debug inter-pair:0  rcv info SuperiorDesignated |
| 47.620 | stopped | captures and streams stopped |
| 47.657 | switch-a1 log | script,info networka reboot-b-secondary end |
| 47.692 | switch-a2 log | script,info networka reboot-b-secondary end |
| 47.734 | switch-b1 log | script,info networka reboot-b-secondary end |
| 47.777 | switch-b2 log | script,info networka reboot-b-secondary end |
| 47.782 | switch log | marker 'networka reboot-b-secondary end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
