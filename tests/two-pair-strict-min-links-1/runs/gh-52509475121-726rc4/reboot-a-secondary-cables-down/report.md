# FAIL — reboot-a-secondary-cables-down

Reboot switch-a2 in its checked role as pair A's MLAG secondary. Its data cables go down at the guest reset and come back as RouterOS starts each port. Measure two streams through the MLAG primaries and one through the MLAG secondaries, with each path checked in both directions before the reboot.

- Flood check: 10.110.0.255 A frame was seen more than once across the sender's bond members.; 10.110.0.99 A frame was seen more than once across the sender's bond members.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-secondaries → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host1:bond0 → host2:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host2:bond0 → host1:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch-a2 with its cables down | host1:via-secondaries → host2:bond0 | 5 s | 3 at one ping every 100 ms | 0.104073 to 0.311116 s | pass |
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

## Reboot of switch-a2

Reboot switch-a2 with its cables down · pass

- Uptime before dispatch was 60 s. The switch reported 18 s at +21.3258 s.
- QEMU reported the switch's reset at +0.297489 s, and its cables switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 were down at both ends by +0.38564 s.
- The switch started its port behind switch-a2:eth1 at +16.2416 s, and that cable was up at both ends by +16.2816 s.
- The switch started its port behind switch-a2:eth2 at +16.245 s, and that cable was up at both ends by +16.2842 s.
- The switch started its port behind switch-a2:eth3 at +16.2483 s, and that cable was up at both ends by +16.2918 s.
- Full lab state was pass at +23.085 s, against a 60 s limit.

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
- switch-a1:eth1 · 193 frames (97 from 52:54:00:15:0e:01, 96 from 52:54:00:62:64:01), most in 10 s: 72, from 25.7361 s (Reboot switch-a2 with its cables down), most in 1 s: 30 · pass.
- switch-a2:eth1 · 193 frames (97 from 52:54:00:15:0e:01, 96 from 52:54:00:62:64:01), most in 10 s: 72, from 25.7361 s (Reboot switch-a2 with its cables down), most in 1 s: 30 · pass.

## Frame-rate check · pair-b-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch-b1:eth1 · 250 frames (125 from 52:54:00:1c:c0:01, 125 from 52:54:00:5b:86:01), most in 10 s: 52, from 0.248331 s (quiet window), most in 1 s: 12 · pass.
- switch-b2:eth1 · 250 frames (125 from 52:54:00:1c:c0:01, 125 from 52:54:00:5b:86:01), most in 10 s: 52, from 0.248323 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch-a1 · 51 samples, 0 unreachable, longest interval 1.00066 s.
- switch-a2 · 37 samples, 3 unreachable, longest interval 6.00001 s.
- switch-b1 · 51 samples, 0 unreachable, longest interval 1.00083 s.
- switch-b2 · 51 samples, 0 unreachable, longest interval 1.00019 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch-a2 with its cables down**: first state other than connected: switch-a1 connecting at 8.770 s; first unreachable sample: switch-a2 at 8.771 s; traffic back: host1-to-host2 no outage, host2-to-host1 no outage, host1-via-secondaries-to-host2 at 8.838 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: yes (switch-a1 connected, switch-a2 connected, switch-b1 connected, switch-b2 connected).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | -0.230 | 3.770 | 175 | 139 |
| switch-a1 | ether2 | -0.230 | 3.770 | 108 | 28 |
| switch-a1 | ether3 | -0.230 | 3.770 | 164 | 89 |
| switch-a1 | ether4 | -0.230 | 3.770 | 93 | 162 |
| switch-a1 | host2 | -0.230 | 3.770 | 93 | 162 |
| switch-a1 | inter-pair | -0.230 | 3.770 | 164 | 89 |
| switch-a1 | lo | -0.230 | 3.770 | 1 | 1 |
| switch-a1 | mgmt | -0.230 | 3.770 | 177 | 137 |
| switch-a2 | ether1 | -0.230 | 3.771 | 177 | 139 |
| switch-a2 | ether2 | -0.230 | 3.771 | 28 | 108 |
| switch-a2 | ether3 | -0.230 | 3.771 | 49 | 53 |
| switch-a2 | ether4 | -0.230 | 3.771 | 55 | 47 |
| switch-a2 | host2 | -0.230 | 3.771 | 55 | 47 |
| switch-a2 | inter-pair | -0.230 | 3.771 | 49 | 53 |
| switch-a2 | lo | -0.230 | 3.771 | 1 | 1 |
| switch-a2 | mgmt | -0.230 | 3.771 | 179 | 136 |
| switch-b1 | ether1 | -0.229 | 3.771 | 188 | 143 |
| switch-b1 | ether2 | -0.229 | 3.771 | 111 | 30 |
| switch-b1 | ether3 | -0.229 | 3.771 | 89 | 165 |
| switch-b1 | ether4 | -0.229 | 3.771 | 169 | 87 |
| switch-b1 | host1 | -0.229 | 3.771 | 169 | 87 |
| switch-b1 | inter-pair | -0.229 | 3.771 | 89 | 165 |
| switch-b1 | lo | -0.229 | 3.771 | 1 | 1 |
| switch-b1 | mgmt | -0.229 | 3.771 | 190 | 141 |
| switch-b2 | ether1 | -0.228 | 3.772 | 198 | 147 |
| switch-b2 | ether2 | -0.228 | 3.772 | 28 | 107 |
| switch-b2 | ether3 | -0.228 | 3.772 | 53 | 49 |
| switch-b2 | ether4 | -0.228 | 3.772 | 53 | 47 |
| switch-b2 | host1 | -0.228 | 3.772 | 53 | 47 |
| switch-b2 | inter-pair | -0.228 | 3.772 | 53 | 49 |
| switch-b2 | lo | -0.228 | 3.772 | 1 | 1 |
| switch-b2 | mgmt | -0.228 | 3.772 | 200 | 146 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 3.770 | 7.770 | 36 | 26 |
| switch-a1 | ether2 | 3.770 | 7.770 | 89 | 10 |
| switch-a1 | ether3 | 3.770 | 7.770 | 157 | 82 |
| switch-a1 | ether4 | 3.770 | 7.770 | 81 | 156 |
| switch-a1 | host2 | 3.770 | 7.770 | 81 | 156 |
| switch-a1 | inter-pair | 3.770 | 7.770 | 157 | 82 |
| switch-a1 | mgmt | 3.770 | 7.770 | 36 | 26 |
| switch-a2 | ether1 | 3.771 | 7.771 | 34 | 25 |
| switch-a2 | ether2 | 3.771 | 7.771 | 10 | 89 |
| switch-a2 | ether3 | 3.771 | 7.771 | 42 | 43 |
| switch-a2 | ether4 | 3.771 | 7.771 | 41 | 41 |
| switch-a2 | host2 | 3.771 | 7.771 | 41 | 41 |
| switch-a2 | inter-pair | 3.771 | 7.771 | 42 | 43 |
| switch-a2 | mgmt | 3.771 | 7.771 | 34 | 25 |
| switch-b1 | ether1 | 3.771 | 7.771 | 28 | 21 |
| switch-b1 | ether2 | 3.771 | 7.771 | 65 | 6 |
| switch-b1 | ether3 | 3.771 | 7.771 | 62 | 119 |
| switch-b1 | ether4 | 3.771 | 7.771 | 118 | 62 |
| switch-b1 | host1 | 3.771 | 7.771 | 118 | 62 |
| switch-b1 | inter-pair | 3.771 | 7.771 | 62 | 119 |
| switch-b1 | mgmt | 3.771 | 7.771 | 28 | 21 |
| switch-b2 | ether1 | 3.772 | 7.772 | 37 | 28 |
| switch-b2 | ether2 | 3.772 | 7.772 | 8 | 87 |
| switch-b2 | ether3 | 3.772 | 7.772 | 43 | 42 |
| switch-b2 | ether4 | 3.772 | 7.772 | 41 | 41 |
| switch-b2 | host1 | 3.772 | 7.772 | 41 | 41 |
| switch-b2 | inter-pair | 3.772 | 7.772 | 43 | 42 |
| switch-b2 | mgmt | 3.772 | 7.772 | 37 | 28 |

**Reboot switch-a2 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 7.770 | 46.770 | 358 | 309 |
| switch-a1 | ether2 | 7.770 | 46.770 | 521 | 85 |
| switch-a1 | ether3 | 7.770 | 46.770 | 1727 | 978 |
| switch-a1 | ether4 | 7.770 | 46.770 | 985 | 1725 |
| switch-a1 | bridge | 7.770 | 46.770 | 4 | 0 |
| switch-a1 | host2 | 7.770 | 46.770 | 985 | 1725 |
| switch-a1 | inter-pair | 7.770 | 46.770 | 1727 | 978 |
| switch-a1 | lo | 7.770 | 46.770 | 1 | 1 |
| switch-a1 | mgmt | 7.770 | 46.770 | 359 | 307 |
| switch-a2 | ether1 | 7.771 | 46.771 | 313 | 249 |
| switch-a2 | ether2 | 7.771 | 46.771 | 76 | 483 |
| switch-a2 | ether3 | 7.771 | 46.771 | 209 | 205 |
| switch-a2 | ether4 | 7.771 | 46.771 | 208 | 201 |
| switch-a2 | bridge | 7.771 | 46.771 | 2 | 0 |
| switch-a2 | host2 | 7.771 | 46.771 | 208 | 201 |
| switch-a2 | inter-pair | 7.771 | 46.771 | 209 | 205 |
| switch-a2 | lo | 7.771 | 46.771 | 2 | 2 |
| switch-a2 | mgmt | 7.771 | 46.771 | 290 | 231 |
| switch-b1 | ether1 | 7.771 | 46.771 | 358 | 309 |
| switch-b1 | ether2 | 7.771 | 46.771 | 855 | 293 |
| switch-b1 | ether3 | 7.771 | 46.771 | 979 | 1728 |
| switch-b1 | ether4 | 7.771 | 46.771 | 1732 | 790 |
| switch-b1 | host1 | 7.771 | 46.771 | 1732 | 790 |
| switch-b1 | inter-pair | 7.771 | 46.771 | 979 | 1728 |
| switch-b1 | lo | 7.771 | 46.771 | 1 | 1 |
| switch-b1 | mgmt | 7.771 | 46.771 | 360 | 308 |
| switch-b2 | ether1 | 7.772 | 46.772 | 355 | 316 |
| switch-b2 | ether2 | 7.772 | 46.772 | 293 | 853 |
| switch-b2 | ether3 | 7.772 | 46.772 | 217 | 224 |
| switch-b2 | ether4 | 7.772 | 46.772 | 236 | 413 |
| switch-b2 | host1 | 7.772 | 46.772 | 236 | 413 |
| switch-b2 | inter-pair | 7.772 | 46.772 | 217 | 224 |
| switch-b2 | lo | 7.772 | 46.772 | 1 | 1 |
| switch-b2 | mgmt | 7.772 | 46.772 | 356 | 315 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch-a1 | ether1 | 46.770 | 49.770 | 24 | 19 |
| switch-a1 | ether2 | 46.770 | 49.770 | 64 | 6 |
| switch-a1 | ether3 | 46.770 | 49.770 | 119 | 61 |
| switch-a1 | ether4 | 46.770 | 49.770 | 61 | 119 |
| switch-a1 | host2 | 46.770 | 49.770 | 61 | 119 |
| switch-a1 | inter-pair | 46.770 | 49.770 | 119 | 61 |
| switch-a1 | mgmt | 46.770 | 49.770 | 25 | 19 |
| switch-a2 | ether1 | 46.771 | 49.771 | 24 | 21 |
| switch-a2 | ether2 | 46.771 | 49.771 | 6 | 64 |
| switch-a2 | ether3 | 46.771 | 49.771 | 31 | 32 |
| switch-a2 | ether4 | 46.771 | 49.771 | 31 | 32 |
| switch-a2 | host2 | 46.771 | 49.771 | 31 | 32 |
| switch-a2 | inter-pair | 46.771 | 49.771 | 31 | 32 |
| switch-a2 | mgmt | 46.771 | 49.771 | 24 | 21 |
| switch-b1 | ether1 | 46.771 | 49.771 | 37 | 28 |
| switch-b1 | ether2 | 46.771 | 49.771 | 86 | 10 |
| switch-b1 | ether3 | 46.771 | 49.771 | 80 | 156 |
| switch-b1 | ether4 | 46.771 | 49.771 | 156 | 80 |
| switch-b1 | host1 | 46.771 | 49.771 | 156 | 80 |
| switch-b1 | inter-pair | 46.771 | 49.771 | 80 | 156 |
| switch-b1 | mgmt | 46.771 | 49.771 | 37 | 28 |
| switch-b2 | ether1 | 46.772 | 49.772 | 27 | 20 |
| switch-b2 | ether2 | 46.772 | 49.772 | 8 | 66 |
| switch-b2 | ether3 | 46.772 | 49.772 | 32 | 31 |
| switch-b2 | ether4 | 46.772 | 49.772 | 32 | 32 |
| switch-b2 | host1 | 46.772 | 49.772 | 32 | 32 |
| switch-b2 | inter-pair | 46.772 | 49.772 | 32 | 31 |
| switch-b2 | mgmt | 46.772 | 49.772 | 27 | 20 |

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 51 samples, 0 unreachable, longest interval 1.00073 s.
- host2 · 51 samples, 0 unreachable, longest interval 1.0008 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | -0.228 | 3.773 | 78 | 160 |
| host1 | eth2 | -0.228 | 3.773 | 41 | 44 |
| host2 | eth1 | -0.226 | 3.774 | 152 | 86 |
| host2 | eth2 | -0.226 | 3.774 | 41 | 46 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 3.773 | 7.773 | 84 | 161 |
| host1 | eth2 | 3.773 | 7.773 | 43 | 42 |
| host2 | eth1 | 3.774 | 7.774 | 161 | 83 |
| host2 | eth2 | 3.774 | 7.774 | 43 | 42 |

**Reboot switch-a2 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 7.773 | 46.780 | 789 | 1730 |
| host1 | eth2 | 7.773 | 46.780 | 412 | 236 |
| host2 | eth1 | 7.774 | 46.780 | 1724 | 985 |
| host2 | eth2 | 7.774 | 46.780 | 211 | 224 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host1 | eth1 | 46.780 | 49.780 | 61 | 119 |
| host1 | eth2 | 46.780 | 49.780 | 32 | 32 |
| host2 | eth1 | 46.780 | 49.780 | 119 | 61 |
| host2 | eth2 | 46.780 | 49.780 | 31 | 31 |

## Flood check

**fail**
- host2:bond0 → 10.110.0.255 · 495 frames at one every 100 ms, 1 returned to the sender, 42 reached the witness host1:bond0 once.
- host2:bond0 → 10.110.0.99 · 496 frames at one every 100 ms, 1 returned to the sender, 43 reached the witness host1:bond0 once.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch-a1 -0.679514 to 52.0742 s, switch-a2 -0.646242 to 52.108 s, switch-b1 -0.603957 to 52.1347 s, switch-b2 -0.579301 to 52.1698 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.485 | test | reboot-a-secondary-cables-down started in lab two-pair-strict-min-links-1 |
| -0.709 | state | lab state before the test, try 1: pass |
| -0.680 | switch-a1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.646 | switch-a2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.604 | switch-b1 log | script,info networka reboot-a-secondary-cables-down start |
| -0.579 | switch-b2 log | script,info networka reboot-a-secondary-cables-down start |
| -0.578 | switch log | marker 'networka reboot-a-secondary-cables-down start' written on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.242 | state | check before the steps: pass |
| -0.242 | state | All four switches run RouterOS 7.26rc4. pass |
| -0.242 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| -0.242 | state | All four switches run with spanning tree off. pass |
| -0.242 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| -0.242 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| -0.242 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| -0.242 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| -0.242 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.230 | state | watching MLAG state on switch-a1, switch-a2, switch-b1, switch-b2 |
| -0.230 | state | watching host bonds on host1, host2 |
| -0.230 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.230 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.229 | switch-b1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.228 | switch-b2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.228 | host1 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:1c:c0:03 |
| -0.228 | host1 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:1c:c0:03 |
| -0.226 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:0e:03 |
| -0.226 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:15:0e:03 |
| -0.062 | capture | started at host1:bond0 |
| -0.062 | capture | started at host1:eth1 |
| -0.062 | capture | started at host1:eth2 |
| -0.062 | capture | started at host1:via-secondaries |
| -0.062 | capture | started at host2:bond0 |
| -0.062 | capture | started at host2:eth1 |
| -0.062 | capture | started at host2:eth2 |
| -0.062 | capture | started at switch-a1:eth1 |
| -0.062 | capture | started at switch-a2:eth1 |
| -0.062 | capture | started at switch-b1:eth1 |
| -0.062 | capture | started at switch-b1:eth2 |
| -0.062 | capture | started at switch-b2:eth1 |
| -0.062 | capture | started at switch-b2:eth2 |
| -0.008 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host2-to-host1 | started from host2:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | host1-via-secondaries-to-host2 | started from host1:via-secondaries to host2:bond0 at 10.110.0.12 |
| -0.002 | flood check | started from host2:bond0 to 10.110.0.255 |
| -0.001 | flood check | started from host2:bond0 to 10.110.0.99 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.379 | quiet window | clean |
| 4.379 | step | Baseline |
| 8.379 | step | Reboot switch-a2 with its cables down |
| 8.491 | reboot | dispatching the reboot to switch-a2 |
| 8.531 | switch-a1 log | bridge,warning "bridge" peer rebooted |
| 8.531 | switch-a1 log | bridge,warning "bridge" peer link down |
| 8.533 | switch-a2 log | bridge,warning "bridge" peer disconnected |
| 8.533 | switch-a2 log | bridge,warning "bridge" peer link down |
| 8.534 | reboot | switch-a2 command returned: accepted |
| 8.734 | host1-via-secondaries-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.311 s, request absent at destination; lost requests seen at host1:eth1 0 of 2, host1:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch-b1:eth2 0 of 2, switch-b2:eth2 2 of 2 |
| 8.770 | switch-a1 MLAG | mlag-state connecting, mlag-active-role — |
| 8.771 | switch-a2 MLAG | unreachable: Device did not acknowledge the command |
| 8.789 | reboot | switch-a2 reset; setting switch-a2:eth1, switch-a2:eth2, switch-a2:eth3 down |
| 8.874 | cable | switch-a2:eth3 set down |
| 8.875 | cable | switch-a2:eth2 set down |
| 8.875 | cable | switch-a2:eth2 down at both ends |
| 8.877 | cable | switch-a2:eth3 down at both ends, seen at host2:eth2 after 2 ms |
| 8.877 | cable | switch-a2:eth1 set down |
| 8.877 | cable | switch-a2:eth1 down at both ends |
| 8.891 | switch-b2 log | interface,info inter-pair link down |
| 9.213 | switch-a1 log | interface,info ether2 link down |
| 9.775 | host2 eth2 | carrier yes → no, eligible yes → no; between 8.774 and 9.822 s |
| 9.778 | switch-b2 log | interface,info ether3 link down |
| 21.771 | switch-a2 MLAG | mlag-state connected, mlag-active-role secondary |
| 23.770 | switch-a1 MLAG | mlag-state peer port not running, mlag-active-role — |
| 24.733 | reboot | switch-a2 started its port behind switch-a2:eth1; setting the cable up |
| 24.736 | reboot | switch-a2 started its port behind switch-a2:eth2; setting the cable up |
| 24.740 | reboot | switch-a2 started its port behind switch-a2:eth3; setting the cable up |
| 24.773 | cable | switch-a2:eth1 set up |
| 24.773 | cable | switch-a2:eth1 up at both ends |
| 24.775 | cable | switch-a2:eth2 set up |
| 24.776 | cable | switch-a2:eth2 up at both ends |
| 24.776 | host2 eth2 | carrier no → yes; between 23.776 and 24.841 s |
| 24.778 | switch-b2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 24.780 | cable | switch-a2:eth3 set up |
| 24.783 | cable | switch-a2:eth3 up at both ends, seen at host2:eth2 after 4 ms |
| 25.209 | switch-a1 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.734 | switch-a2 log | interface,info lo link up |
| 25.734 | switch-a2 log | interface,info mgmt link up |
| 25.734 | switch-a2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 25.743 | switch-a2 log | interface,info host2 link up |
| 25.770 | switch-a1 MLAG | mlag-state connected, mlag-active-role primary |
| 25.777 | host2 eth2 | aggregator 1 → 2, partner system 52:54:00:15:0e:03 → 00:00:00:00:00:00; between 24.776 and 25.826 s |
| 25.830 | switch-a2 log | script,error collector logging could not find the active management route |
| 26.729 | switch-a2 log | interface,info ether3 link up (speed 10G, full duplex) |
| 26.729 | switch-a2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 26.777 | host2 eth2 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:15:0e:03; between 25.776 and 26.831 s |
| 28.157 | switch-a2 log | interface,info inter-pair link up |
| 28.286 | host1-via-secondaries-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source; lost requests seen at host1:eth1 0 of 1, host1:eth2 1 of 1, host2:eth1 1 of 1, host2:eth2 0 of 1, switch-b1:eth2 1 of 1, switch-b2:eth2 0 of 1; lost replies seen at host1:eth1 0 of 1, host1:eth2 0 of 1, host2:eth1 0 of 1, host2:eth2 1 of 1, switch-b1:eth2 0 of 1, switch-b2:eth2 1 of 1 |
| 28.360 | switch-b2 log | interface,info inter-pair link up |
| 28.777 | host2 eth2 | eligible no → yes; between 27.776 and 28.831 s |
| 31.576 | recovery | full lab state after reboot of switch-a2: pass |
| 47.577 | step | Reboot recovery |
| 50.578 | state | MLAG-state sampling stopped |
| 50.578 | state | host-bond sampling stopped |
| 50.578 | steps | last step ended |
| 51.524 | state | check after the steps: pass |
| 51.524 | state | All four switches run RouterOS 7.26rc4. pass |
| 51.524 | state | Both MLAG pairs are connected, with switch-a1 and switch-b1 as MLAG primaries. pass |
| 51.524 | state | All four switches run with spanning tree off. pass |
| 51.524 | state | The inter-pair bond runs with lacp-strict=yes on all four switches. pass |
| 51.524 | state | The inter-pair bond has min-links=1 on all four switches. pass |
| 51.524 | state | The MLAG bonds to the hosts run with lacp-strict=no and min-links=0. pass |
| 51.524 | state | Both inter-pair bond members are synchronized, collecting and distributing at all four ends. pass |
| 51.524 | state | Both cables of every host are eligible in its LACP bond. pass |
| 51.524 | streams | measurement ended; captures wait for final replies |
| 52.037 | stopped | captures and streams stopped |
| 52.074 | switch-a1 log | script,info networka reboot-a-secondary-cables-down end |
| 52.108 | switch-a2 log | script,info networka reboot-a-secondary-cables-down end |
| 52.135 | switch-b1 log | script,info networka reboot-a-secondary-cables-down end |
| 52.170 | switch-b2 log | script,info networka reboot-a-secondary-cables-down end |
| 52.179 | switch log | marker 'networka reboot-a-secondary-cables-down end' written on switch-a1, switch-a2, switch-b1, switch-b2 |
