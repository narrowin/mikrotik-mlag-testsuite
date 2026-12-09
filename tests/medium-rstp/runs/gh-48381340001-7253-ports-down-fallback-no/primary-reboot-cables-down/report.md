# FAIL — primary-reboot-cables-down

Reboot switch1 in its checked MLAG primary role with its cables following the switch as the ports of a switch on hardware do: up while RouterOS shuts down, down when the guest resets, and each back when the booted RouterOS starts that port. Measure both directions between host1 and host2, plus one stream that crosses switch1 and one that crosses switch2 only, with their paths proven first.

- Step Reboot switch1 with its cables down is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 116 at one ping every 100 ms | 11.9749 to 12.1833 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 116 at one ping every 100 ms | 11.976 to 12.1834 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 116 at one ping every 100 ms | 11.968 to 12.175 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 114 at one ping every 100 ms | 11.975 to 12.1833 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 with its cables down · pass

- Uptime before dispatch was 55 s. The switch reported 8 s at +10.3767 s.
- QEMU reported the switch's reset at +0.285049 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.378289 s.
- The switch started its port behind switch1:eth1 at +5.29207 s, and that cable was up at both ends by +5.33269 s.
- The switch started its port behind switch1:eth2 at +5.29261 s, and that cable was up at both ends by +5.33252 s.
- The switch started its port behind switch1:eth3 at +5.29924 s, and that cable was up at both ends by +5.33072 s.
- Full lab state was pass at +18.1896 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at host2:eth1 · 39 of 39 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host2-to-host1 replies at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 39 of 39 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 42 samples, 2 unreachable, longest interval 5.00456 s.
- switch2 · 46 samples, 0 unreachable, longest interval 1.00435 s.
- access-switch · 46 samples, 0 unreachable, longest interval 1.00405 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: access-switch None at 8.725 s; first unreachable sample: switch1 at 8.719 s; traffic back: host1-to-host2 at 21.528 s, host2-to-host1 at 21.529 s, host1-via-switch1-to-host2 at 21.528 s, host1-via-switch2-to-host2 at 21.528 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.282 | 3.719 | 184 | 138 |
| switch1 | ether2 | -0.282 | 3.719 | 29 | 29 |
| switch1 | ether3 | -0.282 | 3.719 | 122 | 48 |
| switch1 | ether4 | -0.282 | 3.719 | 50 | 117 |
| switch1 | access-switch | -0.282 | 3.719 | 122 | 48 |
| switch1 | host2 | -0.282 | 3.719 | 50 | 117 |
| switch1 | mgmt | -0.282 | 3.719 | 185 | 139 |
| switch2 | ether1 | -0.280 | 3.724 | 184 | 139 |
| switch2 | ether2 | -0.280 | 3.724 | 29 | 29 |
| switch2 | ether3 | -0.280 | 3.724 | 51 | 122 |
| switch2 | ether4 | -0.280 | 3.724 | 124 | 46 |
| switch2 | access-switch | -0.280 | 3.724 | 51 | 122 |
| switch2 | host2 | -0.280 | 3.724 | 124 | 46 |
| switch2 | mgmt | -0.280 | 3.724 | 186 | 140 |
| access-switch | ether1 | -0.280 | 3.724 | 182 | 139 |
| access-switch | ether2 | -0.280 | 3.724 | 49 | 122 |
| access-switch | ether3 | -0.280 | 3.724 | 122 | 51 |
| access-switch | ether4 | -0.280 | 3.724 | 156 | 151 |
| access-switch | mgmt | -0.280 | 3.724 | 183 | 140 |
| access-switch | uplink | -0.280 | 3.724 | 171 | 173 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.719 | 7.719 | 35 | 30 |
| switch1 | ether2 | 3.719 | 7.719 | 8 | 10 |
| switch1 | ether3 | 3.719 | 7.719 | 124 | 44 |
| switch1 | ether4 | 3.719 | 7.719 | 43 | 121 |
| switch1 | access-switch | 3.719 | 7.719 | 124 | 44 |
| switch1 | host2 | 3.719 | 7.719 | 43 | 121 |
| switch1 | mgmt | 3.719 | 7.719 | 35 | 30 |
| switch2 | ether1 | 3.724 | 7.724 | 32 | 29 |
| switch2 | ether2 | 3.724 | 7.724 | 10 | 8 |
| switch2 | ether3 | 3.724 | 7.724 | 45 | 124 |
| switch2 | ether4 | 3.724 | 7.724 | 123 | 43 |
| switch2 | access-switch | 3.724 | 7.724 | 45 | 124 |
| switch2 | host2 | 3.724 | 7.724 | 123 | 43 |
| switch2 | mgmt | 3.724 | 7.724 | 31 | 29 |
| access-switch | ether1 | 3.724 | 7.725 | 39 | 25 |
| access-switch | ether2 | 3.724 | 7.725 | 44 | 124 |
| access-switch | ether3 | 3.724 | 7.725 | 124 | 45 |
| access-switch | ether4 | 3.724 | 7.725 | 158 | 160 |
| access-switch | mgmt | 3.724 | 7.725 | 39 | 25 |
| access-switch | uplink | 3.724 | 7.725 | 168 | 169 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.719 | 41.726 | 447 | 335 |
| switch1 | ether2 | 7.719 | 41.726 | 140 | 115 |
| switch1 | ether3 | 7.719 | 41.726 | 663 | 227 |
| switch1 | ether4 | 7.719 | 41.726 | 225 | 651 |
| switch1 | access-switch | 7.719 | 41.726 | 663 | 228 |
| switch1 | bridge | 7.719 | 41.726 | 6 | 0 |
| switch1 | host2 | 7.719 | 41.726 | 225 | 652 |
| switch1 | mgmt | 7.719 | 41.726 | 418 | 314 |
| switch2 | ether1 | 7.724 | 41.728 | 391 | 324 |
| switch2 | ether2 | 7.724 | 41.728 | 118 | 145 |
| switch2 | ether3 | 7.724 | 41.728 | 351 | 679 |
| switch2 | ether4 | 7.724 | 41.728 | 681 | 343 |
| switch2 | access-switch | 7.724 | 41.728 | 351 | 679 |
| switch2 | bridge | 7.724 | 41.728 | 4 | 0 |
| switch2 | host2 | 7.724 | 41.728 | 681 | 343 |
| switch2 | mgmt | 7.724 | 41.728 | 391 | 321 |
| access-switch | ether1 | 7.725 | 41.728 | 417 | 326 |
| access-switch | ether2 | 7.725 | 41.728 | 239 | 691 |
| access-switch | ether3 | 7.725 | 41.728 | 679 | 351 |
| access-switch | ether4 | 7.725 | 41.728 | 850 | 1193 |
| access-switch | mgmt | 7.725 | 41.728 | 417 | 323 |
| access-switch | uplink | 7.725 | 41.728 | 918 | 1042 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 41.726 | 44.726 | 25 | 22 |
| switch1 | ether2 | 41.726 | 44.726 | 11 | 8 |
| switch1 | ether3 | 41.726 | 44.726 | 94 | 31 |
| switch1 | ether4 | 41.726 | 44.726 | 35 | 90 |
| switch1 | access-switch | 41.726 | 44.726 | 94 | 31 |
| switch1 | host2 | 41.726 | 44.726 | 35 | 90 |
| switch1 | mgmt | 41.726 | 44.726 | 26 | 24 |
| switch2 | ether1 | 41.728 | 44.728 | 24 | 22 |
| switch2 | ether2 | 41.728 | 44.728 | 8 | 11 |
| switch2 | ether3 | 41.728 | 44.728 | 33 | 91 |
| switch2 | ether4 | 41.728 | 44.728 | 91 | 33 |
| switch2 | access-switch | 41.728 | 44.728 | 33 | 91 |
| switch2 | host2 | 41.728 | 44.728 | 91 | 33 |
| switch2 | mgmt | 41.728 | 44.728 | 24 | 22 |
| access-switch | ether1 | 41.728 | 44.728 | 26 | 22 |
| access-switch | ether2 | 41.728 | 44.728 | 32 | 94 |
| access-switch | ether3 | 41.728 | 44.728 | 91 | 33 |
| access-switch | ether4 | 41.728 | 44.728 | 119 | 117 |
| access-switch | mgmt | 41.728 | 44.728 | 26 | 22 |
| access-switch | uplink | 41.728 | 44.728 | 123 | 127 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 455 samples, 0 unreachable, longest interval 0.193797 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.080 | 4.126 | 128 | 52 |
| host2 | eth2 | -0.080 | 4.126 | 48 | 134 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.126 | 8.129 | 119 | 44 |
| host2 | eth2 | 4.126 | 8.129 | 43 | 121 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.129 | 42.416 | 691 | 240 |
| host2 | eth2 | 8.129 | 42.416 | 346 | 690 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 42.416 | 45.418 | 90 | 34 |
| host2 | eth2 | 42.416 | 45.418 | 34 | 92 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.310 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -1.618 | state | lab state before the test, try 1: pass |
| -1.595 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.563 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.524 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.517 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.282 | state | check before the steps: pass |
| -0.282 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.282 | state | All three switches run RSTP. pass |
| -0.282 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.282 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.282 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.282 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.282 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.282 | state | watching host bonds on host2 |
| -0.282 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.280 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.280 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:62:bb:03 |
| -0.280 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:62:bb:03 |
| -0.280 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.069 | capture | started at access-switch:eth1 |
| -0.069 | capture | started at access-switch:eth2 |
| -0.069 | capture | started at host1:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at host2:eth1 |
| -0.069 | capture | started at host2:eth2 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.013 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.010 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.007 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.217 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.217 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.217 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.223 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.223 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.223 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.136 | quiet window | clean |
| 4.136 | step | Baseline |
| 4.218 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.218 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.218 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.219 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.219 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.219 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.136 | step | Reboot switch1 with its cables down |
| 8.223 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.223 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.223 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.248 | reboot | dispatching the reboot to switch1 |
| 8.286 | reboot | switch1 command returned: accepted |
| 8.416 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.416 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.417 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.533 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.615 | cable | switch1:eth3 set down |
| 8.621 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.625 | cable | switch1:eth1 set down |
| 8.626 | cable | switch1:eth1 down at both ends |
| 8.626 | cable | switch1:eth2 set down |
| 8.626 | cable | switch1:eth2 down at both ends |
| 8.630 | host2 eth1 | carrier yes → no; between 8.529 and 8.684 s |
| 8.691 | access-switch log | interface,info ether2 link down |
| 8.719 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.730 | host2 eth1 | eligible yes → no; between 8.629 and 8.784 s |
| 9.482 | switch2 log | interface,info ether2 link down |
| 9.485 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.485 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.485 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.485 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.485 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 9.485 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 9.485 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_AGREE |
| 9.485 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.485 | switch2 log | bridge,warning "bridge" peer link down |
| 9.485 | access-switch log | bridge,stp uplink:0  discarding |
| 9.553 | host2-to-host1 | 114 pings lost at one ping every 100 ms, traffic stopped for 11.976 to 12.183 s, request absent at destination; lost requests seen at access-switch:eth1 39 of 114, access-switch:eth2 69 of 114, host2:eth1 45 of 114, host2:eth2 69 of 114, switch1:eth1 65 of 114, switch2:eth1 65 of 114 |
| 9.553 | host1-via-switch2-to-host2 | 114 pings lost at one ping every 100 ms, traffic stopped for 11.975 to 12.183 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 114, access-switch:eth2 0 of 114, host2:eth1 0 of 114, host2:eth2 0 of 114, switch1:eth1 0 of 114, switch2:eth1 0 of 114 |
| 9.554 | host1-to-host2 | 114 pings lost at one ping every 100 ms, traffic stopped for 11.975 to 12.183 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 114, access-switch:eth2 0 of 114, host2:eth1 0 of 114, host2:eth2 0 of 114, switch1:eth1 0 of 114, switch2:eth1 0 of 114 |
| 9.560 | host1-via-switch1-to-host2 | 114 pings lost at one ping every 100 ms, traffic stopped for 11.968 to 12.175 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 114, access-switch:eth2 0 of 114, host2:eth1 0 of 114, host2:eth2 0 of 114, switch1:eth1 0 of 114, switch2:eth1 0 of 114 |
| 9.725 | switch2 MLAG | mlag-state peer port not running, mlag-active-role — |
| 11.450 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.450 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.451 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 11.451 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.451 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.451 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.451 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 13.451 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 13.534 | host2 eth1 | carrier no → yes; between 13.434 and 13.601 s |
| 13.540 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 13.541 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 13.547 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 13.576 | cable | switch1:eth3 set up |
| 13.579 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 3 ms |
| 13.581 | cable | switch1:eth2 set up |
| 13.581 | cable | switch1:eth2 up at both ends |
| 13.581 | cable | switch1:eth1 set up |
| 13.581 | cable | switch1:eth1 up at both ends |
| 13.691 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 13.734 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:62:bb:03 → 00:00:00:00:00:00; between 13.634 and 13.783 s |
| 14.484 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 14.535 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:62:bb:03; between 14.435 and 14.600 s |
| 14.541 | switch2 log | bridge,stp ether2:0  learning |
| 14.541 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.541 | switch2 log | bridge,stp ether2:0  forwarding |
| 14.541 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 14.541 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 14.541 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.541 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 14.541 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 14.541 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 14.541 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d3 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.543 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.543 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x7d { TC LEARN FWD AGREE DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.544 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.544 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_SYNCED |
| 14.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.724 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 14.725 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 15.535 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 15.535 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 15.570 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.571 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.133 | host2 eth1 | eligible no → yes; between 17.033 and 17.183 s |
| 17.451 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 17.451 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 17.571 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.572 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.572 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 17.572 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.572 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.572 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.572 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 17.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 17.572 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 17.572 | switch1 log | bridge,stp access-switch:0  learning |
| 17.572 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 17.572 | switch1 log | bridge,stp access-switch:0  forwarding |
| 17.572 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 17.572 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 17.572 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 17.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 17.573 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 17.573 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 19.571 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.571 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.571 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.040 | recovery | full lab state after reboot of switch1: fail |
| 20.450 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 20.580 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 20.580 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 21.571 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.571 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.571 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.571 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 21.571 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 21.572 | access-switch log | bridge,stp uplink:0  learning |
| 21.572 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 21.572 | access-switch log | bridge,stp uplink:0  forwarding |
| 21.572 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 23.578 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.579 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.579 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 25.576 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.576 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.576 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 26.438 | recovery | full lab state after reboot of switch1: pass |
| 27.571 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.572 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 29.572 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.572 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.572 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.574 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.574 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 33.575 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.575 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.575 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 37.574 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.574 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.574 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.438 | step | Reboot recovery |
| 43.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.573 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.573 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.439 | state | MLAG-state sampling stopped |
| 45.483 | state | host-bond sampling stopped |
| 45.483 | steps | last step ended |
| 45.573 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.574 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.574 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.310 | state | check after the steps: pass |
| 47.310 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 47.310 | state | All three switches run RSTP. pass |
| 47.310 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 47.310 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 47.310 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 47.310 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 47.310 | streams | measurement ended; captures wait for final replies |
| 47.581 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.581 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.581 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.821 | stopped | captures and streams stopped |
| 47.843 | access-switch log | script,info networka primary-reboot-cables-down end |
| 47.866 | switch1 log | script,info networka primary-reboot-cables-down end |
| 47.900 | switch2 log | script,info networka primary-reboot-cables-down end |
| 47.910 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
