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
| Reboot switch1 with its cables down | host1:eth1 → host2:bond0 | 5 s | 71 at one ping every 100 ms | 7.07299 to 7.28001 s | fail |
| Reboot switch1 with its cables down | host2:bond0 → host1:eth1 | 5 s | 71 at one ping every 100 ms | 7.07201 to 7.2798 s | fail |
| Reboot switch1 with its cables down | host1:via-switch1 → host2:bond0 | 5 s | 72 at one ping every 100 ms | 7.07202 to 7.28001 s | fail |
| Reboot switch1 with its cables down | host1:via-switch2 → host2:bond0 | 0 s | 69 at one ping every 100 ms | 7.07301 to 7.28001 s | fail |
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

- Uptime before dispatch was 58 s. The switch reported 9 s at +12.3206 s.
- QEMU reported the switch's reset at +0.315584 s, and its cables switch1:eth1, switch1:eth2, switch1:eth3 were down at both ends by +0.404644 s.
- The switch started its port behind switch1:eth1 at +7.21507 s, and that cable was up at both ends by +7.27327 s.
- The switch started its port behind switch1:eth2 at +7.2159 s, and that cable was up at both ends by +7.27582 s.
- The switch started its port behind switch1:eth3 at +7.22647 s, and that cable was up at both ends by +7.27559 s.
- Full lab state was pass at +26.645 s, against a 60 s limit.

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

- switch1 · 49 samples, 2 unreachable, longest interval 5.00538 s.
- switch2 · 55 samples, 0 unreachable, longest interval 1.00018 s.
- access-switch · 55 samples, 0 unreachable, longest interval 1.00079 s.

After each reboot or power action, from the start of its step to its end. Traffic is back at the end of each stream's longest outage in the step.

- **Reboot switch1 with its cables down**: first state other than connected: switch2 connecting at 8.765 s; first unreachable sample: switch1 at 8.764 s; traffic back: host1-to-host2 at 30.546 s, host2-to-host1 at 30.521 s, host1-via-switch1-to-host2 at 30.553 s, host1-via-switch2-to-host2 at 30.506 s; a state other than connected before traffic came back: yes; every switch connected in the last sample of the step: no (switch1 connected, switch2 connected, access-switch None).

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.237 | 3.764 | 136 | 107 |
| switch1 | ether2 | -0.237 | 3.764 | 35 | 35 |
| switch1 | ether3 | -0.237 | 3.764 | 131 | 52 |
| switch1 | ether4 | -0.237 | 3.764 | 57 | 122 |
| switch1 | access-switch | -0.237 | 3.764 | 131 | 52 |
| switch1 | host2 | -0.237 | 3.764 | 57 | 122 |
| switch1 | lo | -0.237 | 3.764 | 1 | 1 |
| switch1 | mgmt | -0.237 | 3.764 | 138 | 109 |
| switch2 | ether1 | -0.236 | 3.764 | 129 | 109 |
| switch2 | ether2 | -0.236 | 3.764 | 35 | 35 |
| switch2 | ether3 | -0.236 | 3.764 | 58 | 127 |
| switch2 | ether4 | -0.236 | 3.764 | 132 | 49 |
| switch2 | access-switch | -0.236 | 3.764 | 58 | 127 |
| switch2 | host2 | -0.236 | 3.764 | 132 | 49 |
| switch2 | lo | -0.236 | 3.764 | 1 | 1 |
| switch2 | mgmt | -0.236 | 3.764 | 131 | 111 |
| access-switch | ether1 | -0.236 | 3.765 | 140 | 102 |
| access-switch | ether2 | -0.236 | 3.765 | 52 | 131 |
| access-switch | ether3 | -0.236 | 3.765 | 127 | 58 |
| access-switch | ether4 | -0.236 | 3.765 | 165 | 155 |
| access-switch | lo | -0.236 | 3.765 | 1 | 1 |
| access-switch | mgmt | -0.236 | 3.765 | 143 | 104 |
| access-switch | uplink | -0.236 | 3.765 | 179 | 189 |

**Baseline**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.764 | 7.764 | 33 | 30 |
| switch1 | ether2 | 3.764 | 7.764 | 10 | 10 |
| switch1 | ether3 | 3.764 | 7.764 | 122 | 44 |
| switch1 | ether4 | 3.764 | 7.764 | 43 | 121 |
| switch1 | access-switch | 3.764 | 7.764 | 122 | 44 |
| switch1 | host2 | 3.764 | 7.764 | 43 | 121 |
| switch1 | mgmt | 3.764 | 7.764 | 33 | 30 |
| switch2 | ether1 | 3.764 | 7.765 | 31 | 28 |
| switch2 | ether2 | 3.764 | 7.765 | 10 | 10 |
| switch2 | ether3 | 3.764 | 7.765 | 43 | 123 |
| switch2 | ether4 | 3.764 | 7.765 | 122 | 44 |
| switch2 | access-switch | 3.764 | 7.765 | 43 | 123 |
| switch2 | host2 | 3.764 | 7.765 | 122 | 44 |
| switch2 | mgmt | 3.764 | 7.765 | 31 | 28 |
| access-switch | ether1 | 3.765 | 7.766 | 34 | 28 |
| access-switch | ether2 | 3.765 | 7.766 | 44 | 122 |
| access-switch | ether3 | 3.765 | 7.766 | 124 | 43 |
| access-switch | ether4 | 3.765 | 7.766 | 157 | 160 |
| access-switch | mgmt | 3.765 | 7.766 | 33 | 27 |
| access-switch | uplink | 3.765 | 7.766 | 168 | 165 |

**Reboot switch1 with its cables down**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.764 | 50.016 | 566 | 429 |
| switch1 | ether2 | 7.764 | 50.016 | 144 | 114 |
| switch1 | ether3 | 7.764 | 50.016 | 598 | 216 |
| switch1 | ether4 | 7.764 | 50.016 | 220 | 629 |
| switch1 | access-switch | 7.764 | 50.016 | 598 | 216 |
| switch1 | bridge | 7.764 | 50.016 | 9 | 0 |
| switch1 | host2 | 7.764 | 50.016 | 220 | 629 |
| switch1 | lo | 7.764 | 50.016 | 2 | 2 |
| switch1 | mgmt | 7.764 | 50.016 | 538 | 408 |
| switch2 | ether1 | 7.765 | 50.769 | 516 | 435 |
| switch2 | ether2 | 7.765 | 50.769 | 119 | 152 |
| switch2 | ether3 | 7.765 | 50.769 | 853 | 1222 |
| switch2 | ether4 | 7.765 | 50.769 | 1226 | 837 |
| switch2 | access-switch | 7.765 | 50.769 | 853 | 1222 |
| switch2 | bridge | 7.765 | 50.769 | 4 | 0 |
| switch2 | host2 | 7.765 | 50.769 | 1226 | 837 |
| switch2 | lo | 7.765 | 50.769 | 1 | 1 |
| switch2 | mgmt | 7.765 | 50.769 | 517 | 432 |
| access-switch | ether1 | 7.766 | 50.770 | 549 | 431 |
| access-switch | ether2 | 7.766 | 50.770 | 240 | 661 |
| access-switch | ether3 | 7.766 | 50.770 | 1221 | 853 |
| access-switch | ether4 | 7.766 | 50.770 | 1391 | 1592 |
| access-switch | lo | 7.766 | 50.770 | 1 | 1 |
| access-switch | mgmt | 7.766 | 50.770 | 550 | 429 |
| access-switch | uplink | 7.766 | 50.770 | 1461 | 1514 |

**Reboot recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 50.016 | 53.016 | 26 | 24 |
| switch1 | ether2 | 50.016 | 53.016 | 6 | 6 |
| switch1 | ether3 | 50.016 | 53.016 | 94 | 33 |
| switch1 | ether4 | 50.016 | 53.016 | 32 | 90 |
| switch1 | access-switch | 50.016 | 53.016 | 94 | 33 |
| switch1 | host2 | 50.016 | 53.016 | 32 | 90 |
| switch1 | mgmt | 50.016 | 53.016 | 26 | 24 |
| switch2 | ether1 | 50.769 | 53.769 | 22 | 19 |
| switch2 | ether2 | 50.769 | 53.769 | 8 | 8 |
| switch2 | ether3 | 50.769 | 53.769 | 32 | 90 |
| switch2 | ether4 | 50.769 | 53.769 | 89 | 32 |
| switch2 | access-switch | 50.769 | 53.769 | 32 | 90 |
| switch2 | host2 | 50.769 | 53.769 | 89 | 32 |
| switch2 | mgmt | 50.769 | 53.769 | 22 | 19 |
| access-switch | ether1 | 50.770 | 53.771 | 30 | 22 |
| access-switch | ether2 | 50.770 | 53.771 | 32 | 92 |
| access-switch | ether3 | 50.770 | 53.771 | 90 | 32 |
| access-switch | ether4 | 50.770 | 53.771 | 116 | 116 |
| access-switch | mgmt | 50.770 | 53.771 | 30 | 22 |
| access-switch | uplink | 50.770 | 53.771 | 122 | 124 |

## Host bonds

Diagnostic only, sampled every 0.1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host2 · 541 samples, 0 unreachable, longest interval 0.122932 s.

**quiet window**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | -0.034 | 4.171 | 125 | 44 |
| host2 | eth2 | -0.034 | 4.171 | 45 | 126 |

**Baseline**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 4.171 | 8.175 | 122 | 45 |
| host2 | eth2 | 4.171 | 8.175 | 43 | 122 |

**Reboot switch1 with its cables down**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 8.175 | 50.958 | 681 | 241 |
| host2 | eth2 | 8.175 | 50.958 | 836 | 1219 |

**Reboot recovery**

| Host | Member | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| host2 | eth1 | 50.958 | 53.961 | 90 | 32 |
| host2 | eth2 | 50.958 | 53.961 | 32 | 89 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.674 | test | primary-reboot-cables-down started in lab medium-mlag-rstp |
| -6.937 | state | lab state before the test, try 1: fail |
| -1.585 | state | lab state before the test, try 2: pass |
| -1.555 | access-switch log | script,info networka primary-reboot-cables-down start |
| -1.513 | switch1 log | script,info networka primary-reboot-cables-down start |
| -1.487 | switch2 log | script,info networka primary-reboot-cables-down start |
| -1.485 | switch log | marker 'networka primary-reboot-cables-down start' written on access-switch, switch1, switch2 |
| -0.248 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.248 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.248 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.237 | state | check before the steps: pass |
| -0.237 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.237 | state | All three switches run RSTP. pass |
| -0.237 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.237 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.237 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.237 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.237 | state | watching MLAG state on switch1, switch2, access-switch |
| -0.237 | state | watching host bonds on host2 |
| -0.237 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.236 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.236 | access-switch MLAG | mlag-state —, mlag-active-role — |
| -0.235 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cd:aa:03 |
| -0.235 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:cd:aa:03 |
| -0.121 | capture | started at access-switch:eth1 |
| -0.120 | capture | started at access-switch:eth2 |
| -0.120 | capture | started at host1:eth1 |
| -0.120 | capture | started at host1:via-switch2 |
| -0.120 | capture | started at host2:bond0 |
| -0.120 | capture | started at host2:eth1 |
| -0.120 | capture | started at host2:eth2 |
| -0.120 | capture | started at switch1:eth1 |
| -0.120 | capture | started at switch2:eth1 |
| -0.069 | capture | started at host1:via-switch1 |
| -0.015 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.012 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| -0.008 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.751 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.751 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.751 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.752 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.752 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.752 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 4.212 | quiet window | clean |
| 4.213 | step | Baseline |
| 5.751 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.751 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.751 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.751 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.751 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.751 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.213 | step | Reboot switch1 with its cables down |
| 8.345 | reboot | dispatching the reboot to switch1 |
| 8.396 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.397 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.397 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.397 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 8.397 | switch2 log | bridge,warning "bridge" peer rebooted |
| 8.397 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.397 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.397 | switch2 log | bridge,warning "bridge" peer link down |
| 8.399 | switch1 log | bridge,warning "bridge" peer disconnected |
| 8.399 | switch1 log | bridge,warning "bridge" peer link down |
| 8.400 | reboot | switch1 command returned: accepted |
| 8.522 | host1-via-switch1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.417 s, request absent at destination; lost requests seen at access-switch:eth1 3 of 3, access-switch:eth2 0 of 3, host2:eth1 0 of 3, host2:eth2 0 of 3, switch1:eth1 0 of 3, switch2:eth1 0 of 3 |
| 8.586 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.601 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.106 to 0.312 s, reply absent at source; lost requests seen at access-switch:eth1 0 of 2, access-switch:eth2 2 of 2, host2:eth1 0 of 2, host2:eth2 2 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2; lost replies seen at access-switch:eth1 0 of 2, access-switch:eth2 0 of 2, host2:eth1 2 of 2, host2:eth2 0 of 2, switch1:eth1 0 of 2, switch2:eth1 0 of 2 |
| 8.661 | reboot | switch1 reset; setting switch1:eth1, switch1:eth2, switch1:eth3 down |
| 8.738 | cable | switch1:eth3 set down |
| 8.743 | cable | switch1:eth3 down at both ends, seen at host2:eth1 after 5 ms |
| 8.747 | cable | switch1:eth1 set down |
| 8.747 | cable | switch1:eth1 down at both ends |
| 8.750 | cable | switch1:eth2 set down |
| 8.750 | cable | switch1:eth2 down at both ends |
| 8.764 | switch1 MLAG | unreachable: Device did not acknowledge the command |
| 8.765 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 8.775 | host2 eth1 | carrier yes → no, eligible yes → no; between 8.675 and 8.840 s |
| 8.885 | access-switch log | interface,info ether2 link down |
| 8.960 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.961 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 8.961 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 9.155 | switch2 log | interface,info ether2 link down |
| 10.960 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.960 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 10.960 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 12.961 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.961 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 12.961 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 14.770 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 14.961 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.961 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 14.961 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 15.560 | reboot | switch1 started its port behind switch1:eth1; setting the cable up |
| 15.561 | reboot | switch1 started its port behind switch1:eth2; setting the cable up |
| 15.571 | reboot | switch1 started its port behind switch1:eth3; setting the cable up |
| 15.583 | host2 eth1 | carrier no → yes; between 15.482 and 15.642 s |
| 15.610 | cable | switch1:eth3 set up |
| 15.618 | cable | switch1:eth1 set up |
| 15.618 | cable | switch1:eth1 up at both ends |
| 15.621 | cable | switch1:eth3 up at both ends, seen at host2:eth1 after 11 ms |
| 15.621 | cable | switch1:eth2 set up |
| 15.621 | cable | switch1:eth2 up at both ends |
| 15.683 | host2 eth1 | aggregator 2 → 1, partner system 52:54:00:cd:aa:03 → 00:00:00:00:00:00; between 15.582 and 15.748 s |
| 15.884 | access-switch log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.150 | switch2 log | interface,info ether2 link up (speed 10G, full duplex) |
| 16.960 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.960 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 16.960 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 18.960 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.960 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 18.960 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 20.961 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.961 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 20.961 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 21.556 | switch1 log | bridge,warning "bridge" peer link down |
| 22.085 | recovery | full lab state after reboot of switch1: fail |
| 22.961 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.961 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 22.961 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 23.403 | switch2 log | bridge,stp ether2:0  learning |
| 23.403 | switch1 log | bridge,stp ether2:0  learning |
| 23.403 | switch1 log | bridge,stp ether2:0  forwarding |
| 23.404 | switch2 log | bridge,stp ether2:0  forwarding |
| 23.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.404 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.404 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 23.404 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 23.404 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.404 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d1 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.404 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.404 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 23.404 | access-switch log | bridge,stp uplink:0  discarding |
| 23.406 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.407 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.407 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.407 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 23.407 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 23.410 | switch1 log | interface,info access-switch link up |
| 23.416 | switch1 log | interface,info host2 link up |
| 23.417 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 23.418 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| 23.418 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 23.418 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 23.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 23.419 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.425 | switch1 log | bridge,stp host2:0  becomes Designated |
| 23.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 23.425 | switch1 log | bridge,stp host2:0  learning |
| 23.425 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 23.425 | switch1 log | bridge,stp host2:0  forwarding |
| 23.433 | host1-via-switch2-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.073 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69, switch1:eth1 0 of 69, switch2:eth1 0 of 69 |
| 23.441 | host2 eth1 | aggregator 1 → 2, partner system 00:00:00:00:00:00 → 52:54:00:cd:aa:03; between 23.340 and 23.495 s |
| 23.449 | host2-to-host1 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 23 of 69, host2:eth1 46 of 69, host2:eth2 23 of 69, switch1:eth1 69 of 69, switch2:eth1 69 of 69 |
| 23.473 | host1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.073 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69, switch1:eth1 0 of 69, switch2:eth1 0 of 69 |
| 23.481 | host1-via-switch1-to-host2 | 69 pings lost at one ping every 100 ms, traffic stopped for 7.072 to 7.28 s, request absent at destination; lost requests seen at access-switch:eth1 0 of 69, access-switch:eth2 0 of 69, host2:eth1 0 of 69, host2:eth2 0 of 69, switch1:eth1 0 of 69, switch2:eth1 0 of 69 |
| 23.560 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| 23.560 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 23.766 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 24.012 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 24.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.592 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 25.961 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 25.961 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 26.043 | host2 eth1 | eligible no → yes; between 25.943 and 26.098 s |
| 26.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.592 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 26.592 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 28.534 | recovery | full lab state after reboot of switch1: fail |
| 28.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.593 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 28.963 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 28.963 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 28.963 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 28.963 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 28.963 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.964 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.964 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 28.964 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 28.964 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 29.964 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.964 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.965 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 29.965 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x4e { PROP AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.965 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 30.588 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.588 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.588 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.588 | access-switch log | bridge,stp uplink:0  becomes Root |
| 30.588 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 30.588 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 30.588 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 30.588 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 30.588 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 30.588 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 30.588 | access-switch log | bridge,stp uplink:0  learning |
| 30.588 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 30.588 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 30.589 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.589 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 30.589 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 30.590 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.590 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 30.590 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 30.590 | switch1 log | bridge,stp access-switch:0  learning |
| 30.590 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 30.591 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 30.591 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 30.591 | access-switch log | bridge,stp uplink:0  forwarding |
| 30.591 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 30.591 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.591 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 30.591 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.593 | switch1 log | bridge,stp access-switch:0  forwarding |
| 30.593 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 30.593 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 30.593 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 30.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.587 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.587 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 32.587 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.962 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 33.583 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 33.583 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 34.592 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 34.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.990 | recovery | full lab state after reboot of switch1: pass |
| 36.593 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.593 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 36.593 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 38.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 38.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 40.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 40.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 42.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 42.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 44.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 46.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 46.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 48.595 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 48.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 50.594 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 50.990 | step | Reboot recovery |
| 52.595 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.595 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 52.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.991 | state | MLAG-state sampling stopped |
| 54.015 | state | host-bond sampling stopped |
| 54.016 | steps | last step ended |
| 54.594 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.594 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 54.595 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.821 | state | check after the steps: pass |
| 55.821 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 55.821 | state | All three switches run RSTP. pass |
| 55.821 | state | The MLAG pair is the RSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 55.821 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 55.821 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 55.821 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 55.821 | streams | measurement ended; captures wait for final replies |
| 56.337 | stopped | captures and streams stopped |
| 56.377 | access-switch log | script,info networka primary-reboot-cables-down end |
| 56.410 | switch1 log | script,info networka primary-reboot-cables-down end |
| 56.440 | switch2 log | script,info networka primary-reboot-cables-down end |
| 56.445 | switch log | marker 'networka primary-reboot-cables-down end' written on access-switch, switch1, switch2 |
