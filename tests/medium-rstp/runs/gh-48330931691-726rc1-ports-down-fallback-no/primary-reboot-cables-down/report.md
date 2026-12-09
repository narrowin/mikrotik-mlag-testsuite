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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 72 at one ping every 100 ms | 7.17504 to 7.38405 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 71 at one ping every 100 ms | 7.07202 to 7.28002 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 72 at one ping every 100 ms | 7.17602 to 7.38403 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 70 at one ping every 100 ms | 7.176 to 7.38401 s | fail |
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

- Uptime before dispatch was 59 s. The switch reported 9 s at +12.3669 s.
- QEMU reported the switch's reset at +0.318729 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.401532 s.
- The switch started its port behind switch1:eth1 at +7.26615 s, and that cable was up at both ends by +7.33253 s.
- The switch started its port behind switch1:eth2 at +7.26689 s, and that cable was up at both ends by +7.32878 s.
- The switch started its port behind switch1:eth3 at +7.27483 s, and that cable was up at both ends by +7.32474 s.
- Full lab state was pass at +26.7679 s, against a 60 s limit.

## Path check · Baseline

**pass**
- host1-to-host2 requests at access-switch:eth2 · 38 of 38 delivered pings.
- host1-to-host2 requests at host2:eth2 · 38 of 38 delivered pings.
- host1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at host2:eth1 · 38 of 38 delivered pings.
- host2-to-host1 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host2-to-host1 replies at access-switch:eth2 · 38 of 38 delivered pings.
- host2-to-host1 replies at host2:eth2 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 requests at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at access-switch:eth1 · 38 of 38 delivered pings.
- host1-via-switch1-to-host2 replies at host2:eth1 · 38 of 38 delivered pings.
- host1-via-switch2-to-host2 requests at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 requests at host2:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at access-switch:eth2 · 39 of 39 delivered pings.
- host1-via-switch2-to-host2 replies at host2:eth2 · 39 of 39 delivered pings.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 50 samples, 2 unreachable, longest interval 5.00058 s.
- switch2 · 55 samples, 0 unreachable, longest interval 1.00019 s.
- access-switch · 55 samples, 0 unreachable, longest interval 1.00055 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.794 s; first unreachable sample: switch1 at 8.793 s; traffic back: host1-to-host2 at 30.556 s, host2-to-host1 at 30.524 s, host1-via-switch1-to-host2 at 30.572 s, host1-via-switch2-to-host2 at 30.532 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.207 | 3.793 | 133 | 114 |
| switch1 | ether2 | -0.207 | 3.793 | 29 | 30 |
| switch1 | ether3 | -0.207 | 3.793 | 133 | 50 |
| switch1 | ether4 | -0.207 | 3.793 | 55 | 121 |
| switch1 | access-switch | -0.207 | 3.793 | 133 | 50 |
| switch1 | host2 | -0.207 | 3.793 | 55 | 121 |
| switch1 | lo | -0.207 | 3.793 | 1 | 1 |
| switch1 | mgmt | -0.207 | 3.793 | 135 | 116 |
| switch2 | ether1 | -0.207 | 3.793 | 128 | 110 |
| switch2 | ether2 | -0.207 | 3.793 | 32 | 31 |
| switch2 | ether3 | -0.207 | 3.793 | 51 | 127 |
| switch2 | ether4 | -0.207 | 3.793 | 132 | 48 |
| switch2 | access-switch | -0.207 | 3.793 | 51 | 127 |
| switch2 | host2 | -0.207 | 3.793 | 132 | 48 |
| switch2 | lo | -0.207 | 3.793 | 1 | 1 |
| switch2 | mgmt | -0.207 | 3.793 | 130 | 112 |
| access-switch | ether1 | -0.206 | 3.794 | 143 | 109 |
| access-switch | ether2 | -0.206 | 3.794 | 52 | 136 |
| access-switch | ether3 | -0.206 | 3.794 | 128 | 52 |
| access-switch | ether4 | -0.206 | 3.794 | 164 | 154 |
| access-switch | lo | -0.206 | 3.794 | 1 | 1 |
| access-switch | mgmt | -0.206 | 3.794 | 145 | 110 |
| access-switch | uplink | -0.206 | 3.794 | 180 | 188 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.793 | 7.793 | 34 | 28 |
| switch1 | ether2 | 3.793 | 7.793 | 12 | 12 |
| switch1 | ether3 | 3.793 | 7.793 | 124 | 44 |
| switch1 | ether4 | 3.793 | 7.793 | 43 | 121 |
| switch1 | access-switch | 3.793 | 7.793 | 124 | 44 |
| switch1 | host2 | 3.793 | 7.793 | 43 | 121 |
| switch1 | mgmt | 3.793 | 7.793 | 34 | 28 |
| switch2 | ether1 | 3.793 | 7.794 | 31 | 27 |
| switch2 | ether2 | 3.793 | 7.794 | 12 | 12 |
| switch2 | ether3 | 3.793 | 7.794 | 45 | 125 |
| switch2 | ether4 | 3.793 | 7.794 | 124 | 44 |
| switch2 | access-switch | 3.793 | 7.794 | 45 | 125 |
| switch2 | host2 | 3.793 | 7.794 | 124 | 44 |
| switch2 | mgmt | 3.793 | 7.794 | 31 | 27 |
| access-switch | ether1 | 3.794 | 7.795 | 36 | 30 |
| access-switch | ether2 | 3.794 | 7.795 | 45 | 125 |
| access-switch | ether3 | 3.794 | 7.795 | 125 | 45 |
| access-switch | ether4 | 3.794 | 7.795 | 159 | 162 |
| access-switch | mgmt | 3.794 | 7.795 | 36 | 30 |
| access-switch | uplink | 3.794 | 7.795 | 170 | 170 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.793 | 51.042 | 572 | 434 |
| switch1 | ether2 | 7.793 | 51.042 | 148 | 118 |
| switch1 | ether3 | 7.793 | 51.042 | 649 | 229 |
| switch1 | ether4 | 7.793 | 51.042 | 229 | 659 |
| switch1 | access-switch | 7.793 | 51.042 | 649 | 229 |
| switch1 | bridge | 7.793 | 51.042 | 10 | 0 |
| switch1 | host2 | 7.793 | 51.042 | 229 | 659 |
| switch1 | lo | 7.793 | 51.042 | 2 | 2 |
| switch1 | mgmt | 7.793 | 51.042 | 544 | 414 |
| switch2 | ether1 | 7.794 | 50.797 | 519 | 438 |
| switch2 | ether2 | 7.794 | 50.797 | 123 | 156 |
| switch2 | ether3 | 7.794 | 50.797 | 848 | 1214 |
| switch2 | ether4 | 7.794 | 50.797 | 1217 | 835 |
| switch2 | access-switch | 7.794 | 50.797 | 848 | 1214 |
| switch2 | bridge | 7.794 | 50.797 | 4 | 0 |
| switch2 | host2 | 7.794 | 50.797 | 1217 | 835 |
| switch2 | lo | 7.794 | 50.797 | 1 | 1 |
| switch2 | mgmt | 7.794 | 50.797 | 520 | 435 |
| access-switch | ether1 | 7.795 | 50.799 | 553 | 420 |
| access-switch | ether2 | 7.795 | 50.799 | 239 | 676 |
| access-switch | ether3 | 7.795 | 50.799 | 1213 | 848 |
| access-switch | ether4 | 7.795 | 50.799 | 1385 | 1587 |
| access-switch | lo | 7.795 | 50.799 | 1 | 1 |
| access-switch | mgmt | 7.795 | 50.799 | 554 | 418 |
| access-switch | uplink | 7.795 | 50.799 | 1452 | 1524 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 51.042 | 54.042 | 25 | 24 |
| switch1 | ether2 | 51.042 | 54.042 | 9 | 8 |
| switch1 | ether3 | 51.042 | 54.042 | 92 | 32 |
| switch1 | ether4 | 51.042 | 54.042 | 32 | 90 |
| switch1 | access-switch | 51.042 | 54.042 | 92 | 32 |
| switch1 | host2 | 51.042 | 54.042 | 32 | 90 |
| switch1 | mgmt | 51.042 | 54.042 | 25 | 24 |
| switch2 | ether1 | 50.797 | 53.798 | 24 | 22 |
| switch2 | ether2 | 50.797 | 53.798 | 8 | 9 |
| switch2 | ether3 | 50.797 | 53.798 | 32 | 88 |
| switch2 | ether4 | 50.797 | 53.798 | 89 | 32 |
| switch2 | access-switch | 50.797 | 53.798 | 32 | 88 |
| switch2 | host2 | 50.797 | 53.798 | 89 | 32 |
| switch2 | mgmt | 50.797 | 53.798 | 24 | 22 |
| access-switch | ether1 | 50.799 | 53.800 | 27 | 24 |
| access-switch | ether2 | 50.799 | 53.800 | 32 | 92 |
| access-switch | ether3 | 50.799 | 53.800 | 89 | 32 |
| access-switch | ether4 | 50.799 | 53.800 | 117 | 116 |
| access-switch | mgmt | 50.799 | 53.800 | 27 | 24 |
| access-switch | uplink | 50.799 | 53.800 | 121 | 124 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 541 samples, 0 unreachable, longest interval 0.131252 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.002 | 4.103 | 124 | 44 |
| host2 | eth2 | -0.002 | 4.103 | 44 | 124 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.103 | 8.107 | 120 | 44 |
| host2 | eth2 | 4.103 | 8.107 | 44 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.107 | 51.039 | 684 | 242 |
| host2 | eth2 | 8.107 | 51.039 | 834 | 1216 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 51.039 | 54.042 | 91 | 31 |
| host2 | eth2 | 51.039 | 54.042 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.614 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -6.866 | state | lab state before the test, try 1: fail |
| -1.529 | state | lab state before the test, try 2: pass |
| -1.506 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.479 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.444 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.440 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.208 | state | check before the steps: pass |
| -0.208 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.208 | state | All three switches run RSTP. pass |
| -0.208 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.208 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.208 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.208 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.208 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.208 | state | watching host bonds on host2 |
| -0.207 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.207 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.206 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.204 | host2 eth1 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:dd:a2:03 |
| -0.204 | host2 eth2 | carrier yes, aggregator 1, eligible yes, partner system 52:54:00:dd:a2:03 |
| -0.089 | capture | started at access-switch:eth1 |
| -0.089 | capture | started at access-switch:eth2 |
| -0.089 | capture | started at host1:eth1 |
| -0.089 | capture | started at host1:via-switch1 |
| -0.088 | capture | started at host1:via-switch2 |
| -0.088 | capture | started at host2:bond0 |
| -0.088 | capture | started at host2:eth1 |
| -0.088 | capture | started at host2:eth2 |
| -0.088 | capture | started at switch1:eth1 |
| -0.088 | capture | started at switch2:eth1 |
| -0.030 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.026 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.022 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.018 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.101 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.101 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 0.101 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.098 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.099 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 2.099 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.100 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.100 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 4.100 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.172 | quiet window | clean |
| 4.173 | step | Baseline |
| 6.099 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.099 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 6.099 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.098 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.098 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.098 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.173 | step | Reboot switch1 with its cables down |
| 8.303 | reboot | dispatching the reboot to switch1 |
| 8.353 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.353 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.353 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.353 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.354 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.354 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.354 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.354 | switch2 log | bridge,warning "bridge" peer link down |
| 8.356 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.356 | switch1 log | bridge,warning "bridge" peer link down |
| 8.358 | reboot | switch1 command returned: accepted |
| 8.492 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.313 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.508 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.524 | host1-via-switch1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 2 of 2, access-switch:eth2 0 of 2, host2:eth1 0 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.621 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.695 | cable | switch1:eth3 set down |
| 8.698 | cable | switch1:eth2 set down |
| 8.698 | cable | switch1:eth2 down at both ends |
| 8.699 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 4 ms |
| 8.704 | cable | switch1:eth1 set down |
| 8.704 | cable | switch1:eth1 down at both ends |
| 8.714 | host2 eth1 | carrier yes → no; between 8.613 and 8.768 s |
| 8.793 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.794 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.814 | host2 eth1 | eligible yes → no; between 8.713 and 8.878 s |
| 9.301 | switch2 log | interface,info ether2 link down |
| 9.441 | access-switch log | interface,info ether2 link down |
| 10.170 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.170 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 10.170 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.174 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.175 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.175 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.170 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.170 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.170 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.794 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 15.569 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.569 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.577 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.620 | host2 eth1 | carrier no → yes; between 15.519 and 15.677 s |
| 15.621 | cable | switch1:eth3 set up |
| 15.627 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 6 ms |
| 15.631 | cable | switch1:eth2 set up |
| 15.631 | cable | switch1:eth2 up at both ends |
| 15.635 | cable | switch1:eth1 set up |
| 15.635 | cable | switch1:eth1 up at both ends |
| 15.720 | host2 eth1 | aggregator 1 → 2, partner system 52:54:00:dd:a2:03 → 00:00:00:00:00:00; between 15.620 and 15.785 s |
| 16.170 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.170 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.170 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 16.301 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.443 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 18.169 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.169 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.169 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.169 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.170 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.170 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.564 | switch1 log | bridge,warning "bridge" peer link down |
| 22.122 | recovery | full lab state after reboot of switch1: fail |
| 22.170 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.170 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.170 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.352 | switch1 log | bridge,stp ether2:0  learning |
| 23.352 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.352 | switch2 log | bridge,stp ether2:0  learning |
| 23.353 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.353 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.353 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.353 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.353 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.353 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.353 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.353 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.353 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 23.355 | access-switch log | bridge,stp uplink:0  discarding |
| 23.356 | host1-via-switch2-to-host2 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.176 to 7.384 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 70, access-switch:eth2 0 of 70, host2:eth1 0 of 70, host2:eth2 0 of 70, switch1:eth1 0 of 70, switch2:eth1 0 of 70 |
| 23.356 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.357 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.357 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.357 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.357 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 23.366 | switch1 log | interface,info access-switch link up |
| 23.371 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.372 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.372 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.372 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.373 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.374 | switch1 log | interface,info host2 link up |
| 23.377 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.377 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.377 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.378 | switch1 log | bridge,stp host2:0  learning |
| 23.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.378 | switch1 log | bridge,stp host2:0  forwarding |
| 23.381 | host1-to-host2 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.175 to 7.384 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 70, access-switch:eth2 0 of 70, host2:eth1 0 of 70, host2:eth2 0 of 70, switch1:eth1 0 of 70, switch2:eth1 0 of 70 |
| 23.396 | host1-via-switch1-to-host2 | 70 pings lost at one ping every 100 ms, traffic stopped for 7.176 to 7.384 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 70, access-switch:eth2 0 of 70, host2:eth1 0 of 70, host2:eth2 0 of 70, switch1:eth1 0 of 70, switch2:eth1 0 of 70 |
| 23.452 | host2-to-host1 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 19 of 69, access-switch:eth2 23 of 69, host2:eth1 46 of 69, host2:eth2 23 of 69, switch1:eth1 69 of 69, switch2:eth1 69 of 69 |
| 23.487 | host2 eth1 | aggregator 2 → 1, partner system 00:00:00:00:00:00 → 52:54:00:dd:a2:03; between 23.386 and 23.552 s |
| 23.566 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.566 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.795 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.039 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.591 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.789 | host2 eth1 | eligible no → yes; between 25.688 and 25.838 s |
| 26.170 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 26.170 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.591 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.592 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 27.323 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 27.323 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 27.323 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 27.323 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 27.323 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.323 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.323 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 27.324 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.324 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 28.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.592 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 28.592 | access-switch log | bridge,stp uplink:0  becomes Root |
| 28.592 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 28.592 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 28.592 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 28.592 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 28.592 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.592 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.592 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.593 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x48 { AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.593 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 28.593 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 28.593 | switch1 log | bridge,stp access-switch:0  learning |
| 28.593 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 28.593 | switch1 log | bridge,stp access-switch:0  forwarding |
| 28.593 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 28.593 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 28.593 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 28.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.594 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 28.594 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 28.594 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 28.594 | recovery | full lab state after reboot of switch1: fail |
| 28.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.595 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 30.595 | access-switch log | bridge,stp uplink:0  learning |
| 30.595 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 30.595 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 30.595 | access-switch log | bridge,stp uplink:0  forwarding |
| 30.595 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 31.171 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 31.594 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 31.594 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 32.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.595 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.071 | recovery | full lab state after reboot of switch1: pass |
| 36.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.592 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.592 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.592 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.592 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 44.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.071 | step | Reboot recovery |
| 52.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 54.071 | state | MLAG-state sampling stopped |
| 54.096 | state | host-bond sampling stopped |
| 54.096 | steps | last step ended |
| 54.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.887 | state | check after the steps: pass |
| 55.887 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 55.887 | state | All three switches run RSTP. pass |
| 55.887 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 55.887 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 55.887 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 55.887 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 55.888 | streams | measurement ended; captures wait for final replies |
| 56.403 | stopped | captures and streams stopped |
| 56.442 | access-switch log | script,info networka primary-reboot-cables-down end |
| 56.481 | switch1 log | script,info networka primary-reboot-cables-down end |
| 56.510 | switch2 log | script,info networka primary-reboot-cables-down end |
| 56.511 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
