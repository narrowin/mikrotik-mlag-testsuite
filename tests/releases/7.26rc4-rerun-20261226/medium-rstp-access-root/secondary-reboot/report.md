# ERROR — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

- The run stopped: no reply within 5 s for host1-to-host2, host2-to-host1

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 32 frames (16 from 52:54:00:50:ce:01, 16 from 52:54:00:85:18:01), most in 10 s: 32, from 1.31815 s (quiet window), most in 1 s: 10 · pass.
- switch2:eth1 · 32 frames (16 from 52:54:00:50:ce:01, 16 from 52:54:00:85:18:01), most in 10 s: 32, from 1.31814 s (quiet window), most in 1 s: 10 · pass.

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 6 samples, 0 unreachable, longest interval 1.0001 s.
- switch2 · 6 samples, 0 unreachable, longest interval 1.00017 s.
- access-switch · 6 samples, 0 unreachable, longest interval 1.00064 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

## Host bonds

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host1 · 6 samples, 0 unreachable, longest interval 1.00048 s.
- host2 · 6 samples, 0 unreachable, longest interval 1.00016 s.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | access-switch 0.64708 to 6.792 s, switch1 0.677012 to 6.83644 s, switch2 0.705857 to 6.87676 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| 0.000 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| 0.608 | state | lab state before the test, try 1: pass |
| 0.647 | access-switch log | script,info networka secondary-reboot start |
| 0.677 | switch1 log | script,info networka secondary-reboot start |
| 0.706 | switch2 log | script,info networka secondary-reboot start |
| 0.711 | switch log | marker 'networka secondary-reboot start' written on access-switch, switch1, switch2 |
| 1.069 | state | check before the steps: pass |
| 1.069 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 1.069 | state | All three switches run RSTP. pass |
| 1.069 | state | The access switch is the RSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 1.069 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 1.069 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 1.069 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 1.081 | state | watching MLAG state on switch1, switch2, access-switch |
| 1.081 | state | watching host bonds on host1, host2 |
| 1.081 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 1.082 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 1.082 | access-switch MLAG | mlag-state —, mlag-active-role — |
| 1.083 | host1 bond0 | unreadable: the bond0 report lists no member |
| 1.084 | host2 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:50:ce:03 |
| 1.084 | host2 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:50:ce:03 |
| 1.110 | capture | started at access-switch:eth1 |
| 1.111 | capture | started at access-switch:eth2 |
| 1.111 | capture | started at host1:eth1 |
| 1.111 | capture | started at host1:via-switch1 |
| 1.111 | capture | started at host1:via-switch2 |
| 1.161 | capture | started at host2:bond0 |
| 1.161 | capture | started at host2:eth1 |
| 1.161 | capture | started at host2:eth2 |
| 1.161 | capture | started at switch1:eth1 |
| 1.161 | capture | started at switch2:eth1 |
| 1.215 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| 1.218 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 1.222 | host1-via-switch1-to-host2 | started from host1:via-switch1 to host2:bond0 at 10.110.0.12 |
| 1.225 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 1.225 | flood check | started from host2:bond0 to 10.110.0.255 |
| 1.226 | flood check | started from host2:bond0 to 10.110.0.99 |
| 1.318 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.318 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.318 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.319 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.319 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.318 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.318 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.318 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.319 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.319 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.321 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.322 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.322 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.322 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.322 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.248 | state | MLAG-state sampling stopped |
| 6.248 | state | host-bond sampling stopped |
| 6.249 | streams | measurement ended; captures wait for final replies |
| 6.765 | stopped | captures and streams stopped |
| 6.766 | run error | no reply within 5 s for host1-to-host2, host2-to-host1 |
| 6.792 | access-switch log | script,info networka secondary-reboot end |
| 6.836 | switch1 log | script,info networka secondary-reboot end |
| 6.877 | switch2 log | script,info networka secondary-reboot end |
| 6.885 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
