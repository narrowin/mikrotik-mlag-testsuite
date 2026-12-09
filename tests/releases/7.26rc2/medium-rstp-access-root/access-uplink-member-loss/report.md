# FAIL — access-uplink-member-loss

Disconnect and reconnect the cable between the access switch and the MLAG primary, and measure all four host streams.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host1:eth1 → host2:bond0 | 1 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host2:bond0 → host1:eth1 | 1 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host1:via-switch1 → host2:bond0 | 1 s | unmeasured | unmeasured | error |
| Primary access uplink cable disconnected | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host1:eth1 → host2:bond0 | 4 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host2:bond0 → host1:eth1 | 4 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host1:via-switch1 → host2:bond0 | 4 s | unmeasured | unmeasured | error |
| Primary access uplink cable reconnected | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Uplink recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -9.366 | switch1 log | interface,info ether3 link down |
| -9.366 | switch1 log | interface,info ether4 link down |
| -8.819 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -8.818 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -8.818 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -8.818 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.817 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -8.817 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -8.817 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -8.817 | access-switch log | bridge,stp ether4:0  learning |
| -8.817 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -8.817 | access-switch log | bridge,stp ether4:0  forwarding |
| -8.645 | switch1 log | bridge,stp ether2:0  learning |
| -8.645 | switch1 log | bridge,stp ether2:0  forwarding |
| -8.643 | switch1 log | interface,info access-switch link up |
| -8.635 | switch1 log | interface,info host2 link up |
| -8.629 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.629 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -8.629 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -8.629 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -8.629 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -8.629 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -8.629 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -8.629 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.624 | switch1 log | bridge,stp host2:0  becomes Designated |
| -8.624 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.624 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -8.624 | switch1 log | bridge,stp host2:0  learning |
| -8.624 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -8.624 | switch1 log | bridge,stp host2:0  forwarding |
| -8.596 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -8.596 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -8.595 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -8.595 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -8.595 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -8.595 | switch2 log | bridge,stp host2:0  becomes Designated |
| -8.595 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.595 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -8.595 | switch2 log | bridge,stp host2:0  learning |
| -8.595 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -8.595 | switch2 log | bridge,stp host2:0  forwarding |
| -8.491 | switch1 log | ssh,critical SSH host key regenerated: SHA256:gr5VMLuhKJdpZ82vCoqRsT0vHkyd+vx6ZxtOPJom/jE= |
| -8.366 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -8.366 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| -7.849 | access-switch log | ssh,critical SSH host key regenerated: SHA256:eJzxiRuzPFdJk9E5gICyAtUxuTlg4QaPa7aY3tzuuT0= |
| -7.655 | switch2 log | ssh,critical SSH host key regenerated: SHA256:U1hMOg2EU/8+MlLmXPsJe3eFPWJZ0s09b+UpMdZKeyY= |
| -7.613 | switch1 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:01 vid: 0 - possible vlan misconfiguration |
| -7.482 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.482 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -7.482 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -6.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.851 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.851 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.851 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -6.851 | switch1 log | bridge,stp access-switch:0  learning |
| -6.851 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -6.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -6.851 | switch1 log | bridge,stp access-switch:0  forwarding |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -6.851 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.851 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -6.851 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -6.850 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.850 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.850 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -6.850 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.850 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.850 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -6.850 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.850 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -6.850 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -6.850 | switch2 log | bridge,stp access-switch:0  learning |
| -6.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -6.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -6.850 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -6.849 | switch2 log | bridge,stp access-switch:0  forwarding |
| -6.849 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -6.849 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.849 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -6.849 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -6.849 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -6.849 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -6.486 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -5.655 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -5.485 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.484 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -5.484 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -4.853 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.853 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.853 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.853 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.853 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.853 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.853 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.853 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.853 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.652 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -4.482 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -2.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.851 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.851 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.851 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.851 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.851 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.851 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.850 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.850 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.849 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.849 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.849 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.849 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.849 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.849 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.849 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.848 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.848 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.848 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | access-uplink-member-loss started in lab medium-mlag-rstp-access-root |
| 0.738 | state | lab state before the test, try 1: fail |
| 1.152 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.153 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.153 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.153 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.153 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.153 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.153 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.153 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.153 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.153 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.153 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.154 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.155 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.155 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.155 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.155 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.155 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.155 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.155 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.155 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.155 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.155 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.157 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.157 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.157 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.157 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.157 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.157 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.157 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.157 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.067 | state | lab state before the test, try 2: fail |
| 7.156 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.157 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.157 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.157 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.157 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.157 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.157 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.157 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.157 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.157 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.158 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.159 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.159 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.159 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.159 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.159 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.159 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.159 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.159 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.159 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.159 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.159 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.159 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.159 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.159 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.160 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.160 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.404 | state | lab state before the test, try 3: fail |
| 13.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.161 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.161 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.161 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.161 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.161 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.161 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.161 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.161 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.161 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.161 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.161 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.161 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.163 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.163 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.163 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.163 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.163 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.163 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.163 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.163 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.163 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.163 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.163 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.742 | state | lab state before the test, try 4: fail |
| 17.157 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.157 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.157 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.157 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.157 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.157 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.158 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.158 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.158 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.158 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.158 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.158 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.159 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.159 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.159 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.159 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.160 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.160 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.160 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.160 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.160 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.160 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.160 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.160 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.161 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.162 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.162 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.162 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.162 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.162 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.162 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.162 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.162 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.162 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.162 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.162 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.162 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.078 | state | lab state before the test, try 5: fail |
| 23.164 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.165 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.165 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.165 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.165 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.165 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.165 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.165 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.165 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.165 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.165 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.165 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.166 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.166 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.166 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.166 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.166 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.166 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.167 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.167 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.167 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.167 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.170 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.170 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.170 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.170 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.170 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.170 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.170 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.427 | state | lab state before the test, try 6: fail |
| 29.167 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.168 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.168 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.168 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.168 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.168 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.168 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.168 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.168 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.170 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.170 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.170 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.170 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.170 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.170 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.170 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.776 | state | lab state before the test, try 7: fail |
| 33.170 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.170 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.170 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.170 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.170 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.170 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.170 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.172 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.172 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.172 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.172 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.172 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.172 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.172 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.172 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.172 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.172 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.172 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.174 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.174 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.174 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.174 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.175 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.175 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.175 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.175 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.175 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.116 | state | lab state before the test, try 8: fail |
| 39.167 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.167 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.167 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.167 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.167 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.168 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.168 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.168 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.168 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.168 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.169 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.170 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.170 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.170 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.170 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.170 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.170 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.170 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.170 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.170 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.170 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.167 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.167 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.167 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.167 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.167 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.167 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.167 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.167 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.167 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.167 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.167 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.453 | state | lab state before the test, try 9: fail |
| 45.174 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.174 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.174 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.174 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.174 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.174 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.174 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.174 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.174 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.174 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.174 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.174 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.176 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.176 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.176 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.176 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.176 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.176 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.176 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.176 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.176 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.176 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.176 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.176 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.804 | state | lab state before the test, try 10: fail |
| 49.181 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.182 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.182 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.182 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.182 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.182 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.182 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.182 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.182 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.182 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.182 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.183 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.183 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.183 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.183 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.183 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.183 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.183 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.183 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.183 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.183 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.183 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.183 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.183 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.185 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.185 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.185 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.185 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.185 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.185 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.185 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.185 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.185 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.185 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.185 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.143 | state | lab state before the test, try 11: fail |
| 55.191 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.192 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.192 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.192 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.192 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.192 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.192 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.192 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.192 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.193 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.193 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.193 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.193 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.193 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.193 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.193 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.193 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.193 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.193 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.193 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.193 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.193 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.193 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.194 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.194 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.194 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.194 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.194 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.194 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.194 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.194 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.194 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.194 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.194 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.194 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.491 | state | lab state before the test, try 12: fail |
| 61.191 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.192 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.192 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.192 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.192 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.192 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.192 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.192 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.192 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.192 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.192 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.193 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.193 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.193 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.193 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.193 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.193 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.193 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.193 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.193 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.193 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.193 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.193 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.193 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.828 | state | lab state before the test, try 13: fail |
| 65.195 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.195 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.195 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.195 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.195 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.195 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.195 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.195 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.195 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.195 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.195 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.195 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.195 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.197 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.197 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.197 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.197 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.197 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.197 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.197 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.197 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.197 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.197 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.197 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.197 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.199 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.199 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.199 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.199 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.199 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.199 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.200 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.200 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.200 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.200 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.177 | state | lab state before the test, try 14: fail |
| 71.201 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.202 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.202 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.202 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.202 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.202 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.202 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.202 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.202 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.203 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.203 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.203 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.203 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.203 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.203 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.203 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.203 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.203 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.203 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.203 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.206 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.206 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.206 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.206 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.206 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.206 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.206 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.206 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.525 | state | lab state before the test, try 15: fail |
| 77.207 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.207 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.207 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.207 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.207 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.207 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.208 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.208 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.209 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.210 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.210 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.210 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.210 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.210 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.210 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.210 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.210 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.210 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.210 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.871 | state | lab state before the test, try 16: fail |
| 81.214 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.214 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.214 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.214 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.214 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.214 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.214 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.214 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.214 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.214 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.214 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.215 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.216 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.216 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.216 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.216 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.216 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.216 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.216 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.216 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.216 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.216 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.216 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.216 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.218 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.218 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.218 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.218 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.218 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.218 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.218 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.218 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.218 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.218 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.218 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.218 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.218 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.220 | state | lab state before the test, try 17: fail |
| 87.222 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.222 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.222 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.222 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.222 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.222 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.222 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.222 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.222 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.222 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.222 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.222 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.222 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.224 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.224 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.224 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.224 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.224 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.224 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.224 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.224 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.224 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.224 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.224 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.226 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.226 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.226 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.226 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.226 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.226 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.226 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.227 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.227 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.227 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.227 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.227 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.227 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.572 | state | lab state before the test, try 18: fail |
| 93.233 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.234 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.234 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.234 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.234 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.234 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.234 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.234 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.234 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.234 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.234 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.235 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.236 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.236 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.236 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.236 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.236 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.236 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.236 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.236 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.236 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.236 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.236 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.236 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.900 | state | lab state before the test, try 19: fail |
| 97.240 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.241 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.241 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.241 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.241 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.241 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.241 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.241 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.241 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.241 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.241 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.241 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.241 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.242 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.243 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.243 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.243 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.243 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.243 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.243 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.243 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.243 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.243 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.243 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.243 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.243 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.244 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.245 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.245 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.245 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.245 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.245 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.245 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.245 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.245 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.245 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.245 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.245 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.245 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.228 | state | lab state before the test, try 20: fail |
| 103.254 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.255 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.255 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.255 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.255 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.255 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.255 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.255 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.255 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.255 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.255 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.255 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.255 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.256 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.257 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.257 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.257 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.257 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.257 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.257 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.257 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.257 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.257 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.257 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.257 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.257 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.258 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.259 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.259 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.259 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.259 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.259 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.259 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.259 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.259 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.259 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.259 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.259 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.259 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.575 | state | lab state before the test, try 21: fail |
| 109.262 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.262 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.262 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.262 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.262 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.262 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.262 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.262 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.262 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.262 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.262 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.262 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.262 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.263 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.264 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.264 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.264 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.264 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.264 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.264 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.264 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.264 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.264 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.264 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.264 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.264 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.914 | state | lab state before the test, try 22: fail |
| 113.274 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.274 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.274 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.274 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.274 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.274 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.274 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.275 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.275 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.275 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.275 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.276 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.276 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.276 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.276 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.276 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.276 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.276 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.276 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.276 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.276 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.276 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.276 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.277 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.278 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.278 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.278 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.278 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.278 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.278 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.278 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.278 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.255 | state | lab state before the test, try 23: fail |
| 119.281 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.281 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.281 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.281 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.281 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.281 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.281 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.281 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.281 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.281 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.281 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.021 | access-switch log | script,info networka access-uplink-member-loss end |
| 120.043 | switch1 log | script,info networka access-uplink-member-loss end |
| 120.067 | switch2 log | script,info networka access-uplink-member-loss end |
| 120.069 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
