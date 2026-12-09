# FAIL — secondary-reboot

Reboot switch2 in its checked MLAG secondary role and measure both directions between host1 and host2, plus one stream that crosses switch2 and one that crosses switch1 only, with their paths proven first.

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
| Reboot switch2 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot switch2 | host1:via-switch2 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:via-switch2 → host2:bond0 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -619.258 | switch1 log | interface,info ether3 link down |
| -619.258 | switch1 log | interface,info ether4 link down |
| -618.711 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -618.710 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -618.710 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -618.710 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -618.710 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -618.710 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -618.710 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -618.709 | access-switch log | bridge,stp ether4:0  learning |
| -618.709 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -618.709 | access-switch log | bridge,stp ether4:0  forwarding |
| -618.537 | switch1 log | bridge,stp ether2:0  learning |
| -618.537 | switch1 log | bridge,stp ether2:0  forwarding |
| -618.535 | switch1 log | interface,info access-switch link up |
| -618.527 | switch1 log | interface,info host2 link up |
| -618.522 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -618.521 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -618.521 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -618.521 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -618.521 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -618.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -618.521 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -618.521 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -618.516 | switch1 log | bridge,stp host2:0  becomes Designated |
| -618.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -618.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -618.516 | switch1 log | bridge,stp host2:0  learning |
| -618.516 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -618.516 | switch1 log | bridge,stp host2:0  forwarding |
| -618.488 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -618.488 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -618.487 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -618.487 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -618.487 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -618.487 | switch2 log | bridge,stp host2:0  becomes Designated |
| -618.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -618.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -618.487 | switch2 log | bridge,stp host2:0  learning |
| -618.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -618.487 | switch2 log | bridge,stp host2:0  forwarding |
| -618.383 | switch1 log | ssh,critical SSH host key regenerated: SHA256:gr5VMLuhKJdpZ82vCoqRsT0vHkyd+vx6ZxtOPJom/jE= |
| -618.258 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -618.258 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| -617.741 | access-switch log | ssh,critical SSH host key regenerated: SHA256:eJzxiRuzPFdJk9E5gICyAtUxuTlg4QaPa7aY3tzuuT0= |
| -617.547 | switch2 log | ssh,critical SSH host key regenerated: SHA256:U1hMOg2EU/8+MlLmXPsJe3eFPWJZ0s09b+UpMdZKeyY= |
| -617.505 | switch1 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:01 vid: 0 - possible vlan misconfiguration |
| -617.375 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -617.374 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -617.374 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -616.743 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.743 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -616.743 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -616.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -616.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -616.743 | switch1 log | bridge,stp access-switch:0  learning |
| -616.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -616.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -616.743 | switch1 log | bridge,stp access-switch:0  forwarding |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -616.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.743 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -616.743 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -616.743 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.743 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.743 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -616.742 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -616.742 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -616.742 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -616.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -616.742 | switch2 log | bridge,stp access-switch:0  learning |
| -616.742 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -616.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -616.742 | switch2 log | bridge,stp access-switch:0  forwarding |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -616.742 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -616.742 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -616.742 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -616.742 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -616.378 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -615.547 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -615.377 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -615.376 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -615.376 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -614.746 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.745 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.745 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -614.745 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.745 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -614.745 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -614.745 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.745 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -614.745 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -614.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.745 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -614.745 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -614.745 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -614.545 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -614.374 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -612.743 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -612.743 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -612.743 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -612.743 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -612.743 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -612.743 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -612.743 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -612.743 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -612.743 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -612.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -612.743 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -612.743 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -612.743 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.741 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -610.741 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -610.741 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -610.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.741 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -610.741 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -610.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.741 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -610.741 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -610.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -610.740 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -610.740 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -610.740 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.740 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -608.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -608.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -608.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.739 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -608.739 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -608.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -608.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -608.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -608.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -608.739 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -608.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.738 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -606.738 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -606.738 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -606.738 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.738 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -606.738 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -606.738 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.737 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -606.737 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -606.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -606.737 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -606.737 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -606.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.736 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -604.736 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -604.736 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -604.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.736 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -604.736 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -604.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.736 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -604.736 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -604.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -604.735 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -604.735 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -604.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.736 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -602.736 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -602.736 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -602.736 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.736 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -602.735 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -602.735 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.735 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -602.735 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -602.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -602.735 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -602.735 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -602.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.734 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -600.733 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -600.733 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -600.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.733 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -600.733 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -600.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.733 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -600.733 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -600.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -600.733 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -600.733 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -600.733 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.733 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -598.733 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -598.733 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -598.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.733 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -598.733 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -598.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.732 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -598.732 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -598.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -598.732 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -598.732 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -598.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.731 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -596.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -596.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -596.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.731 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -596.731 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -596.731 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.731 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -596.731 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -596.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -596.731 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -596.731 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -596.731 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.729 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -594.729 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -594.729 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -594.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.729 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -594.729 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -594.729 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.729 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -594.729 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -594.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -594.729 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -594.729 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -594.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.735 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -592.735 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -592.735 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -592.735 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.735 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -592.735 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -592.735 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.735 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -592.735 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -592.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -592.735 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -592.735 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -592.735 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.733 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -590.733 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -590.733 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -590.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.733 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -590.733 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -590.733 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.732 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -590.732 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -590.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -590.732 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -590.732 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -590.732 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.731 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -588.730 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -588.730 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -588.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.730 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -588.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -588.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.730 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -588.730 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -588.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -588.730 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -588.730 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -588.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.728 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -586.728 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -586.728 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -586.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.728 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -586.728 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -586.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.727 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -586.727 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -586.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -586.727 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -586.727 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -586.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.726 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -584.726 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -584.726 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -584.726 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.726 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -584.726 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -584.726 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.726 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -584.726 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -584.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -584.726 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -584.726 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -584.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -582.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -582.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -582.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -582.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -582.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -582.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -582.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -582.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -582.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -582.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.725 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -580.725 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -580.725 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -580.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.725 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -580.724 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -580.724 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -580.724 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -580.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -580.724 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -580.724 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -580.724 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.723 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -578.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -578.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -578.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -578.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -578.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -578.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -578.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -578.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -578.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -578.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.723 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -576.722 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -576.722 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -576.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.722 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -576.722 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -576.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -576.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -576.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -576.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -576.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -576.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.720 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -574.720 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -574.720 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -574.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.720 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -574.720 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -574.720 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.720 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -574.720 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -574.720 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -574.720 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -574.720 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -574.720 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.718 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -572.718 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -572.718 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -572.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.718 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -572.718 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -572.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.718 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -572.718 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -572.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -572.718 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -572.718 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -572.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.725 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -570.725 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -570.725 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -570.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.725 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -570.725 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -570.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.725 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -570.725 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -570.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -570.725 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -570.725 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -570.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.723 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -568.723 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -568.723 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -568.723 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.723 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -568.723 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -568.723 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.722 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -568.722 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -568.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -568.722 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -568.722 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -568.722 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.726 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -566.725 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -566.725 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -566.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.725 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -566.725 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -566.725 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.725 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -566.725 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -566.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -566.725 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -566.725 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -566.725 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.718 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -564.718 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -564.718 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -564.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.718 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -564.718 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -564.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.718 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -564.718 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -564.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -564.718 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -564.718 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -564.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.716 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -562.716 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -562.716 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -562.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.716 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -562.716 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -562.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.716 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -562.716 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -562.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -562.716 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -562.716 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -562.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.711 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -560.711 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -560.711 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -560.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.711 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -560.711 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -560.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.710 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -560.710 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -560.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -560.710 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -560.710 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -560.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.709 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -558.709 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -558.709 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -558.709 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.709 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -558.709 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -558.709 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.709 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -558.709 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -558.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -558.709 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -558.709 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -558.709 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.708 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -556.707 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -556.707 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -556.707 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.707 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -556.707 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -556.707 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.707 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -556.707 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -556.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -556.707 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -556.707 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -556.707 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.701 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -554.701 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -554.701 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -554.701 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.701 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -554.700 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -554.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -554.700 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -554.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -554.700 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -554.700 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -554.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.700 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -552.699 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -552.699 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -552.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.699 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -552.699 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -552.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.699 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -552.699 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -552.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -552.699 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -552.699 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -552.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.699 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -550.699 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -550.699 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -550.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.699 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -550.699 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -550.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.698 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -550.698 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -550.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -550.698 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -550.698 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -550.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.701 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -548.700 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -548.700 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -548.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.700 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -548.700 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -548.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -548.700 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -548.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -548.700 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -548.700 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -548.700 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.700 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -546.699 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -546.699 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -546.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.699 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -546.699 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -546.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.699 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -546.699 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -546.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -546.699 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -546.699 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -546.699 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.698 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -544.697 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -544.697 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -544.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.697 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -544.697 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -544.697 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.697 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -544.697 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -544.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -544.697 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -544.697 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -544.697 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.695 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -542.695 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -542.695 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -542.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.695 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -542.695 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -542.695 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.695 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -542.695 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -542.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -542.695 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -542.695 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -542.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.693 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -540.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -540.693 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -540.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.693 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -540.693 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -540.693 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.693 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -540.693 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -540.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -540.693 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -540.693 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -540.693 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -538.690 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -538.690 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -538.690 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.690 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -538.690 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -538.690 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.690 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -538.690 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -538.690 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -538.690 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -538.690 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -538.690 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.690 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -536.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -536.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -536.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.689 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -536.689 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -536.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.689 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -536.689 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -536.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -536.689 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -536.689 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -536.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.688 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -534.687 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -534.686 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -534.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.686 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -534.686 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -534.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.686 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -534.686 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -534.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -534.686 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -534.686 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -534.686 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.685 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -532.685 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -532.685 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -532.685 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.685 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -532.685 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -532.685 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.685 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -532.685 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -532.685 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -532.685 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -532.685 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -532.685 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.683 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -530.683 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -530.683 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -530.683 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.683 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -530.683 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -530.683 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.682 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -530.682 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -530.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -530.682 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -530.682 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -530.682 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.678 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -528.678 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -528.678 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -528.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.678 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -528.678 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -528.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.678 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -528.678 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -528.678 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -528.678 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -528.678 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -528.678 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.677 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -526.676 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -526.676 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -526.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.676 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -526.676 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -526.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.676 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -526.676 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -526.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -526.676 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -526.676 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -526.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.675 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -524.674 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -524.674 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -524.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.674 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -524.674 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -524.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.674 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -524.674 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -524.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -524.674 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -524.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -524.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.670 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -522.670 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -522.670 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -522.670 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.670 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -522.670 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -522.670 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.670 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -522.670 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -522.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -522.670 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -522.670 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -522.670 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.669 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -520.668 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -520.668 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -520.668 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.668 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -520.668 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -520.668 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.668 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -520.668 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -520.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -520.668 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -520.668 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -520.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.666 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -518.666 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -518.666 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -518.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.666 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -518.666 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -518.666 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.666 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -518.665 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -518.665 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -518.665 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -518.665 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -518.665 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.659 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -516.658 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -516.658 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -516.658 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.658 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -516.658 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -516.658 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.658 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -516.658 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -516.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -516.658 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -516.658 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -516.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.657 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -514.656 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -514.656 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -514.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.656 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -514.656 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -514.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.656 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -514.656 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -514.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -514.656 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -514.656 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -514.656 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.652 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -512.651 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -512.651 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -512.651 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.651 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -512.651 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -512.651 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.651 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -512.651 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -512.651 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -512.651 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -512.651 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -512.651 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.650 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -510.649 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -510.649 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -510.649 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.649 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -510.649 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -510.649 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.649 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -510.649 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -510.649 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -510.649 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -510.649 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -510.649 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.648 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -508.647 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -508.647 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -508.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.647 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -508.647 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -508.647 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.647 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -508.647 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -508.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -508.647 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -508.647 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -508.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.638 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -506.637 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -506.637 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -506.637 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.637 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -506.637 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -506.637 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.637 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -506.637 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -506.637 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -506.637 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -506.637 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -506.637 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.636 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -504.635 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -504.635 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -504.635 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.635 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -504.635 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -504.635 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.635 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -504.635 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -504.635 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -504.635 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -504.635 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -504.635 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.634 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -502.634 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -502.634 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -502.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.634 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -502.634 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -502.634 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.634 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -502.634 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -502.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -502.634 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -502.634 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -502.634 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.630 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.630 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.630 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -500.630 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.630 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -500.630 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -500.630 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.630 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -500.630 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -500.630 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -500.630 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -500.630 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -500.630 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.629 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.629 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.629 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -498.629 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.629 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -498.629 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -498.629 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.628 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -498.628 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -498.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -498.628 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -498.628 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -498.628 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.618 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.618 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.618 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -496.618 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.618 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -496.618 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -496.618 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.618 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -496.618 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -496.618 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -496.618 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -496.618 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -496.618 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.617 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.616 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.616 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -494.616 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.616 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -494.616 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -494.616 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.616 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -494.616 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -494.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -494.616 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -494.616 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -494.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.615 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.614 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.614 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -492.614 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.614 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -492.614 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -492.614 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.614 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -492.614 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -492.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -492.614 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -492.614 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -492.614 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.612 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.611 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.611 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -490.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.611 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -490.611 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -490.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.611 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -490.611 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -490.611 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -490.611 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -490.611 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -490.611 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -489.871 | access-switch log | script,info networka access-uplink-member-loss end |
| -489.849 | switch1 log | script,info networka access-uplink-member-loss end |
| -489.825 | switch2 log | script,info networka access-uplink-member-loss end |
| -488.617 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.616 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.616 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -488.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.616 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -488.616 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -488.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.616 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -488.616 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -488.616 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -488.616 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -488.616 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -488.616 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.608 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.608 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.608 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -486.608 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.608 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -486.608 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -486.608 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.608 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -486.608 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -486.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -486.608 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -486.608 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -486.608 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.607 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.607 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.607 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -484.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.607 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -484.607 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -484.607 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.606 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -484.606 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -484.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -484.606 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -484.606 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -484.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.605 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.605 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.605 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -482.605 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.605 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -482.605 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -482.605 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.604 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -482.604 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -482.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -482.604 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -482.604 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -482.604 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.597 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -480.597 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.597 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -480.597 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -480.597 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.597 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -480.597 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -480.597 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -480.597 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -480.597 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -480.597 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.595 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.594 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.594 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -478.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.594 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -478.594 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -478.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.594 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -478.594 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -478.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -478.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -478.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -478.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.597 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.597 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -476.597 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.597 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -476.597 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -476.597 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.596 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -476.596 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -476.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -476.596 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -476.596 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -476.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.595 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.595 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.595 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -474.595 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.595 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -474.595 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -474.595 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.595 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -474.595 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -474.595 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -474.595 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -474.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -474.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.593 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.593 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.593 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -472.593 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.593 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -472.593 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -472.593 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.592 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -472.592 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -472.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -472.592 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -472.592 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -472.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.595 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.594 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.594 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -470.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.594 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -470.594 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -470.594 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.594 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -470.594 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -470.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -470.594 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -470.594 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -470.594 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.592 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.592 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.592 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -468.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.592 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -468.592 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -468.592 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.592 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -468.592 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -468.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -468.592 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -468.592 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -468.592 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.590 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.590 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.590 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -466.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.590 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -466.589 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -466.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.589 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -466.589 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -466.589 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -466.589 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -466.589 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -466.589 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.590 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.590 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.590 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -464.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.590 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -464.590 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -464.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.590 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -464.590 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -464.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -464.590 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -464.590 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -464.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.589 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.589 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.589 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -462.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.589 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -462.589 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -462.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.588 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -462.588 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -462.588 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -462.588 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -462.588 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -462.588 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.579 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.579 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.579 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -460.579 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.579 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -460.579 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -460.579 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.579 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -460.579 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -460.579 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -460.579 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -460.579 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -460.579 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.578 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.578 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.578 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -458.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.578 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -458.578 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -458.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.578 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -458.578 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -458.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -458.578 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -458.578 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -458.578 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.576 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.576 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.576 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -456.576 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.576 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -456.576 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -456.576 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -456.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -456.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -456.575 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -456.575 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -456.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.577 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.577 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.577 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -454.577 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.577 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -454.577 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -454.577 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.577 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -454.577 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -454.577 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -454.577 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -454.577 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -454.577 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -452.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -452.574 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -452.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.574 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -452.574 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -452.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -452.574 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -452.574 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -452.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.573 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.572 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.572 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -450.572 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.572 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -450.572 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -450.572 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -450.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -450.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -450.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -450.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -450.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.574 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.574 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.574 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -448.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.574 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -448.574 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -448.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.573 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -448.573 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -448.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -448.573 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -448.573 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -448.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.571 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.571 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -446.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.571 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -446.571 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -446.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.571 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -446.571 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -446.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -446.571 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -446.571 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -446.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -444.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -444.575 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -444.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -444.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -444.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -444.575 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -444.575 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -444.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.573 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -442.573 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -442.573 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -442.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.573 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -442.573 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -442.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -442.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -442.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -442.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -442.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -442.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -440.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -440.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -440.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -440.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -440.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.570 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -440.570 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -440.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -440.570 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -440.570 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -440.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.576 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -438.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -438.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -438.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -438.575 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -438.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -438.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -438.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -438.575 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -438.575 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -438.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.574 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -436.573 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -436.573 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -436.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.573 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -436.573 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -436.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.573 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -436.573 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -436.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -436.573 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -436.573 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -436.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -434.571 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -434.571 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -434.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.571 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -434.571 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -434.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.571 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -434.571 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -434.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -434.571 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -434.571 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -434.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.576 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -432.576 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -432.576 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -432.576 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.576 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -432.576 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -432.576 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.576 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -432.576 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -432.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -432.576 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -432.576 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -432.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.574 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -430.574 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -430.574 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -430.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.574 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -430.574 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -430.574 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.574 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -430.574 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -430.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -430.574 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -430.573 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -430.573 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.575 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -428.575 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -428.575 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -428.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.575 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -428.575 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -428.575 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -428.575 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -428.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -428.575 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -428.575 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -428.575 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.573 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -426.573 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -426.573 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -426.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.573 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -426.573 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -426.573 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -426.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -426.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -426.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -426.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -426.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.571 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -424.571 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -424.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -424.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -424.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -424.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.570 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -424.570 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -424.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -424.570 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -424.570 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -424.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -422.569 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -422.569 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -422.569 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -422.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -422.569 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -422.569 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -422.569 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -422.568 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -422.568 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -422.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -422.568 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -422.568 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -422.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -420.567 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -420.567 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -420.567 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -420.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -420.567 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -420.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -420.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -420.567 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -420.567 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -420.567 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -420.567 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -420.567 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -420.567 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -418.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -418.565 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -418.565 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -418.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -418.565 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -418.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -418.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -418.565 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -418.565 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -418.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -418.565 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -418.565 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -418.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -416.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -416.563 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -416.563 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -416.563 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -416.563 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -416.563 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -416.563 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -416.563 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -416.563 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -416.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -416.563 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -416.563 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -416.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -414.562 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -414.561 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -414.561 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -414.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -414.561 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -414.561 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -414.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -414.561 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -414.561 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -414.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -414.561 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -414.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -414.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -412.567 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -412.567 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -412.567 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -412.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -412.567 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -412.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -412.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -412.566 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -412.566 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -412.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -412.566 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -412.566 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -412.566 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -410.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -410.564 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -410.564 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -410.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -410.564 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -410.564 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -410.564 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -410.564 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -410.564 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -410.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -410.564 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -410.564 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -410.564 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -408.563 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -408.562 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -408.562 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -408.562 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -408.562 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -408.562 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -408.562 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -408.562 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -408.562 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -408.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -408.562 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -408.562 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -408.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -406.561 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -406.561 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -406.561 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -406.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -406.561 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -406.561 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -406.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -406.561 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -406.561 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -406.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -406.561 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -406.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -406.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -404.560 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -404.559 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -404.559 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -404.559 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -404.559 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -404.559 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -404.559 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -404.559 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -404.559 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -404.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -404.559 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -404.559 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -404.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -402.558 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -402.557 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -402.557 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -402.557 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -402.557 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -402.557 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -402.557 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -402.557 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -402.557 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -402.557 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -402.557 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -402.557 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -402.557 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -400.555 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -400.554 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -400.554 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -400.554 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -400.554 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -400.554 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -400.554 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -400.554 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -400.554 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -400.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -400.554 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -400.554 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -400.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -398.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -398.552 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -398.552 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -398.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -398.552 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -398.552 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -398.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -398.552 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -398.552 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -398.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -398.552 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -398.552 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -398.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -396.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -396.548 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -396.548 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -396.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -396.548 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -396.548 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -396.548 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -396.548 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -396.548 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -396.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -396.548 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -396.548 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -396.548 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -394.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -394.546 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -394.546 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -394.546 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -394.546 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -394.546 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -394.546 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -394.546 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -394.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -394.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -394.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -394.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -394.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -392.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -392.544 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -392.544 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -392.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -392.544 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -392.544 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -392.544 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -392.544 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -392.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -392.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -392.544 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -392.544 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -392.544 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -390.542 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -390.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -390.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -390.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -390.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -390.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -390.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -390.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -390.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -390.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -390.542 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -390.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -390.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -388.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -388.540 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -388.540 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -388.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -388.540 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -388.540 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -388.540 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -388.540 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -388.540 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -388.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -388.540 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -388.540 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -388.540 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -386.539 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -386.538 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -386.538 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -386.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -386.538 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -386.538 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -386.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -386.538 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -386.538 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -386.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -386.538 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -386.538 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -386.538 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -384.528 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -384.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -384.527 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -384.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -384.527 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -384.527 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -384.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -384.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -384.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -384.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -384.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -384.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -384.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -382.526 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -382.525 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -382.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -382.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -382.525 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -382.525 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -382.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -382.525 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -382.525 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -382.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -382.525 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -382.525 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -382.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -380.522 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -380.522 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -380.522 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -380.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -380.522 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -380.522 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -380.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -380.522 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -380.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -380.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -380.522 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -380.522 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -380.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -378.521 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -378.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -378.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -378.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -378.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -378.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -378.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -378.520 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -378.520 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -378.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -378.520 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -378.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -378.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -376.519 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -376.518 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -376.518 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -376.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -376.518 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -376.518 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -376.518 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -376.518 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -376.518 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -376.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -376.518 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -376.518 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -376.518 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -374.514 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -374.514 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -374.514 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -374.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -374.514 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -374.514 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -374.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -374.514 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -374.514 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -374.514 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -374.514 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -374.514 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -374.514 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.512 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.512 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.512 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -372.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.512 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -372.512 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -372.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.511 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -372.511 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -372.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -372.511 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -372.511 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -372.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -370.511 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -370.511 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -370.511 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -370.511 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -370.511 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -370.511 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -370.511 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -370.510 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -370.510 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -370.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -370.510 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -370.510 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -370.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.513 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -368.513 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -368.513 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -368.513 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.513 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -368.512 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -368.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.512 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -368.512 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -368.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.512 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -368.512 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -368.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -368.152 | access-switch log | script,info networka baseline end |
| -368.113 | switch1 log | script,info networka baseline end |
| -368.081 | switch2 log | script,info networka baseline end |
| -366.513 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -366.512 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -366.512 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -366.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.512 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -366.512 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -366.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.512 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -366.512 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -366.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -366.512 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -366.512 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -366.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.509 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -364.509 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -364.509 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -364.509 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.509 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -364.509 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -364.509 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -364.508 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -364.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -364.508 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -364.508 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -364.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.507 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -362.506 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -362.506 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -362.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.506 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -362.506 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -362.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.506 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -362.506 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -362.506 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -362.506 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -362.506 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -362.506 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.508 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -360.508 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -360.508 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -360.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.508 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -360.508 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -360.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -360.508 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -360.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -360.508 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -360.508 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -360.508 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.506 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -358.505 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -358.505 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -358.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.505 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -358.505 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -358.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -358.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -358.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -358.505 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -358.505 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -358.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -356.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -356.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -356.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -356.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -356.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -356.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -356.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -356.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -356.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -356.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.508 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -354.508 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -354.508 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -354.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.508 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -354.507 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -354.507 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.507 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -354.507 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -354.507 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -354.507 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -354.507 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -354.507 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.506 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -352.505 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -352.505 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -352.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.505 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -352.505 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -352.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -352.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -352.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -352.505 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -352.505 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -352.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.504 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -350.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -350.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -350.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -350.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -350.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -350.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -350.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -350.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -350.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -350.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.505 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -348.505 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -348.505 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -348.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.505 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -348.505 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -348.505 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -348.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -348.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -348.505 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -348.505 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -348.505 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -346.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -346.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -346.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -346.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -346.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -346.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -346.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -346.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -346.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -346.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.501 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -344.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -344.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -344.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -344.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -344.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -344.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -344.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -344.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -344.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -344.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.501 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -342.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -342.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -342.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -342.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -342.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -342.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -342.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -342.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -342.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -342.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.499 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -340.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -340.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -340.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -340.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -340.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -340.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -340.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -340.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -340.498 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -340.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.495 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -338.495 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -338.495 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -338.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.495 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -338.495 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -338.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.495 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -338.495 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -338.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -338.495 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -338.495 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -338.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.493 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -336.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -336.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -336.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -336.493 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -336.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -336.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -336.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -336.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -336.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -336.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -334.491 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -334.490 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -334.490 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.490 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -334.490 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -334.490 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.490 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -334.490 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -334.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -334.490 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -334.490 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -334.490 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -332.496 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -332.496 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -332.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.496 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -332.496 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -332.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.495 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -332.495 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -332.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -332.495 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -332.495 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -332.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.494 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -330.494 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -330.494 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -330.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.494 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -330.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -330.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -330.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -330.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -330.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -330.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -330.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.494 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -328.494 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -328.494 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -328.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.494 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -328.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -328.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.494 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -328.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -328.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -328.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -328.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -328.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.489 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -326.489 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -326.489 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -326.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.489 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -326.489 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -326.489 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.489 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -326.489 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -326.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -326.489 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -326.489 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -326.489 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -324.487 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -324.487 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -324.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.487 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -324.487 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -324.487 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -324.486 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -324.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -324.486 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -324.486 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -324.486 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.483 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -322.482 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -322.482 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -322.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.482 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -322.482 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -322.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.482 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -322.482 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -322.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -322.482 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -322.482 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -322.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.481 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -320.481 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -320.481 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -320.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.481 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -320.481 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -320.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.481 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -320.481 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -320.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -320.481 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -320.481 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -320.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -318.479 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -318.479 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -318.479 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.479 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -318.479 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -318.479 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.479 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -318.479 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -318.479 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -318.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -318.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -318.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.469 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -316.469 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -316.469 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -316.469 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.469 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -316.469 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -316.469 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.469 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -316.469 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -316.469 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -316.469 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -316.469 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -316.469 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.467 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -314.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -314.467 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -314.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.467 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -314.467 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -314.467 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.467 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -314.467 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -314.467 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -314.467 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -314.467 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -314.467 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.465 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.465 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.465 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -312.465 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.465 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -312.465 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -312.465 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.464 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.464 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -312.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.464 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -312.464 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -312.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.463 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.463 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -310.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.463 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -310.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -310.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.463 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.463 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -310.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.463 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -310.463 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -310.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.461 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.461 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -308.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.461 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -308.461 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -308.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.461 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.461 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -308.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.461 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -308.461 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -308.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.463 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.463 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.463 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -306.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.463 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -306.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -306.463 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.463 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.463 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -306.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.463 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -306.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -306.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.461 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.461 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -304.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.461 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -304.461 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -304.461 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.461 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.461 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -304.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.461 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -304.461 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -304.461 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.459 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.459 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.459 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -302.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.459 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -302.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -302.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.459 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.459 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -302.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.459 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -302.459 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -302.459 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.457 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.457 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.457 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -300.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.457 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -300.457 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -300.457 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.456 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.456 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -300.456 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.456 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -300.456 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -300.456 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.455 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.454 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.454 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -298.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.454 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -298.454 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -298.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.454 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.454 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -298.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.454 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -298.454 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -298.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.456 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.456 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.456 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -296.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.456 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -296.456 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -296.456 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.455 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.455 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -296.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.455 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -296.455 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -296.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.456 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -294.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.455 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -294.455 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -294.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.455 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.455 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -294.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.455 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -294.455 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -294.455 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.453 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.453 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.453 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -292.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.453 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -292.453 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -292.453 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.453 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.453 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -292.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.453 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -292.453 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -292.453 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.454 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.454 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.454 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -290.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.454 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -290.454 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -290.454 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.454 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.454 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -290.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.454 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -290.454 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -290.454 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.452 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.452 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.452 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -288.452 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.452 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -288.452 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -288.452 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.452 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.452 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -288.452 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.451 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -288.451 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -288.451 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.450 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.450 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.450 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -286.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.450 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -286.450 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -286.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -286.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -286.450 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -286.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.452 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.451 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.451 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -284.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.451 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -284.451 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -284.451 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.451 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.451 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -284.451 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.451 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -284.451 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -284.451 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.450 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.450 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.450 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -282.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.450 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -282.450 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -282.450 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -282.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -282.450 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -282.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.449 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.448 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.448 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -280.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.448 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -280.448 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -280.448 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.448 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.448 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -280.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.448 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -280.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -280.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.443 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.442 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -278.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.442 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -278.442 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -278.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.442 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.442 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -278.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.442 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -278.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -278.442 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.440 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.440 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.440 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -276.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.440 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -276.440 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -276.440 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.440 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.440 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -276.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.440 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -276.440 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -276.440 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -274.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -274.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -274.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -274.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.437 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -274.437 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -274.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -272.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -272.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -272.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -272.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -272.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -272.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -270.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -270.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -270.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.432 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.432 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -270.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.432 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -270.432 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -270.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -268.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -268.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -268.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.435 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.435 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -268.435 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.435 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -268.435 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -268.435 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.433 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.433 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -266.433 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.433 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -266.433 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -266.433 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.433 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.433 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -266.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.433 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -266.433 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -266.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -264.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.431 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -264.431 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -264.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -264.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -264.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -264.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -262.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -262.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -262.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.436 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.436 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -262.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.436 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -262.436 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -262.436 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -260.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -260.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -260.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -260.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -260.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -260.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -258.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -258.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -258.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -258.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.437 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -258.437 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -258.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -256.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -256.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.435 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.435 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -256.435 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.435 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -256.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.433 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.432 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.432 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.432 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.432 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.432 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.432 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.432 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.432 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.432 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.431 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.430 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.430 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.430 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.430 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.430 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.430 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.430 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.430 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.434 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.434 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.163 | access-switch log | script,info networka primary-power-loss end |
| -246.132 | switch1 log | script,info networka primary-power-loss end |
| -246.107 | switch2 log | script,info networka primary-power-loss end |
| -244.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.431 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.431 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.431 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.431 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.434 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.434 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.432 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.432 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.435 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.435 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.435 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.435 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.435 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.434 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.433 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.433 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.433 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.433 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.433 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.433 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.433 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.433 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.433 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.433 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.433 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.432 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.431 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.431 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.431 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.431 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.431 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.431 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.431 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.431 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.431 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.431 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.430 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.430 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.430 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.430 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.430 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.429 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.429 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.429 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.429 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.429 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.429 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.429 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.427 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.427 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.427 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.427 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.427 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.427 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.427 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.427 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.429 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.428 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.428 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.428 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.428 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.428 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.428 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.428 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.428 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.428 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.428 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.426 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.426 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.426 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.426 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.426 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.426 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.426 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.426 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.426 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.426 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.426 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.424 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.424 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.424 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.424 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.424 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.427 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.427 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.427 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.427 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.427 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.427 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.426 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.426 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.426 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.426 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.425 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.424 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.424 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.424 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.424 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.423 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.423 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.423 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.423 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.423 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.423 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.423 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.423 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.423 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.423 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.423 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.423 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.420 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.420 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.420 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.420 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.420 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.420 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.420 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.419 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.418 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.418 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.418 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.418 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.418 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.412 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.412 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.412 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.412 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.412 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.412 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.411 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.411 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.411 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.411 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.410 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.410 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.410 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.410 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.410 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.410 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.409 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.409 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.409 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.409 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.409 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.409 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.408 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.408 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.408 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.408 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.408 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.408 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.407 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.407 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.407 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.407 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.401 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.401 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.401 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.401 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.401 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.400 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.400 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.400 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.400 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.400 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.400 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.399 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.399 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.399 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.399 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.399 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.398 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.398 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.398 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.391 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.391 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.391 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.391 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.391 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.391 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.391 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.391 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.391 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.391 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.391 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.391 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.390 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.390 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.390 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.390 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.390 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.389 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.389 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.389 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.389 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.389 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.389 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.389 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.389 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.388 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.388 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.388 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.388 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.388 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.388 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.387 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.387 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.387 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.387 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.387 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.387 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.387 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.387 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.387 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.387 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.387 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.387 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.387 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.386 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.386 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.386 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.386 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.385 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.384 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.384 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.384 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.384 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.384 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.384 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.384 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.384 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.382 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.381 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.381 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.380 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.380 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.386 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.386 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.386 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.386 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.386 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.386 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.386 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.386 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.386 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.386 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.384 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.384 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.384 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.384 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.384 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.384 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.384 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.384 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.384 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.384 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.384 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.384 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.384 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.384 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.384 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.384 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.382 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.382 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.382 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.382 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.382 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.382 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.382 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.382 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.382 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.382 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.382 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.382 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.380 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.379 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.379 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.379 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.379 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.378 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.378 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.378 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.378 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.378 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.377 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.377 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.377 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.377 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.377 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.377 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.375 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.375 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.375 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.375 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.374 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.374 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.374 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.374 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.374 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.374 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.374 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.374 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.374 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.374 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.374 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.374 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.374 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.374 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.372 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.372 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.372 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.372 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.372 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.371 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.371 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.371 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.371 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.371 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.371 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.372 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.372 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.372 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.372 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.372 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.372 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.372 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.372 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.372 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.372 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.370 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.370 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.370 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.370 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.370 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.370 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.370 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.370 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.370 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.370 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.370 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.368 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.368 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.368 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.368 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.368 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.368 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.368 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.368 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.368 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.368 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.368 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.368 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.368 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.368 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.368 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.368 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.368 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.368 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.368 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.368 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.368 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.368 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.366 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.366 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.366 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.366 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.366 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.366 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.366 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.366 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.364 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.364 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.364 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.364 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.364 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.363 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.363 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.363 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.363 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.365 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.365 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.365 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.364 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.363 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.363 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.363 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.363 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.363 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.363 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.363 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.363 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.365 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.365 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.365 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.363 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.363 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.363 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.363 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.363 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.362 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.362 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.362 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.362 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.361 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.361 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.361 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.361 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.361 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.361 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.361 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.361 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.361 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.361 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.361 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.361 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.360 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.368 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.368 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.368 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.368 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.368 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.368 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.368 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.368 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.368 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.368 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.368 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.368 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.366 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.366 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.366 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.366 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.366 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.366 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.365 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.365 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.365 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.365 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.365 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.364 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.364 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.364 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.364 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.364 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.363 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.363 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.363 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.363 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.363 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.362 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.362 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.362 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.362 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.362 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.362 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.362 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.362 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.362 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.361 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.360 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.360 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.360 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.360 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.360 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.360 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.360 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.360 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.360 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.360 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.360 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.360 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.357 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.357 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.357 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.357 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.357 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.357 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.357 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.357 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.357 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.357 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.357 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.355 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.354 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.354 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.354 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.354 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.354 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.354 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.354 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.354 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.353 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.353 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.353 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.353 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.352 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.352 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.352 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.352 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.352 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.352 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.351 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.350 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.350 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.350 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.350 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.350 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.350 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.350 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.350 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.350 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.350 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.350 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.350 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.348 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.348 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.348 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.348 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.348 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.346 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.346 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.346 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.346 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.346 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.347 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.041 | access-switch log | script,info networka primary-reboot end |
| -124.001 | switch1 log | script,info networka primary-reboot end |
| -123.957 | switch2 log | script,info networka primary-reboot end |
| -122.341 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.340 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.340 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.340 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.340 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.340 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.340 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.340 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.340 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.340 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.333 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.332 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.332 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.332 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.332 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.332 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.332 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.332 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.332 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.332 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.331 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.330 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.330 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.330 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.330 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.330 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.330 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.330 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.330 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.330 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.330 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.330 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.326 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.325 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.325 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.325 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.325 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.325 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.325 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.325 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.325 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.327 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.327 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.327 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.327 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.327 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.327 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.327 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.327 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.327 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.327 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.327 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.327 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.327 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.325 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.325 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.325 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.325 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.325 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.325 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.325 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.325 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.325 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.325 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.325 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.325 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.325 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.325 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.325 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.325 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.325 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.325 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.325 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.325 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.324 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.323 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.323 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.323 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.323 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.323 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.323 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.323 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.323 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.323 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.323 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.323 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.322 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.321 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.321 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.321 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.321 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.321 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.321 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.321 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.321 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.321 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.321 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.325 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.324 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.324 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.324 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.324 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.324 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.324 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.324 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.324 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.324 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.324 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.324 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.323 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.322 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.322 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.322 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.322 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.322 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.322 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.322 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.322 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.322 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.322 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.322 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.322 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.321 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.321 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.321 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.321 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.321 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.321 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.320 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.320 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.320 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.320 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.320 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.320 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.312 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.311 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.311 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.311 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.311 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.311 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.311 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.311 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.311 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.311 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.311 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.311 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.311 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.310 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.310 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.310 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.310 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.310 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.310 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.310 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.309 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.309 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.309 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.309 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.309 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.309 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.302 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.302 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.302 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.302 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.302 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.302 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.302 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.302 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.302 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.301 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.301 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.301 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.301 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.301 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.301 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.300 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.300 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.300 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.300 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.300 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.299 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.299 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.299 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.299 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.299 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.298 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.298 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.298 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.298 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.298 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.290 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.290 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.290 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.290 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.290 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.290 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.290 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.289 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.289 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.289 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.289 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.289 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.289 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.288 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.287 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.287 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.287 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.287 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.287 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.287 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.287 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.287 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.287 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.287 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.287 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.287 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.284 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.283 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.283 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.283 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.283 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.283 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.283 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.283 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.283 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.285 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.284 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.284 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.284 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.284 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.284 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.284 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.284 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.284 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.284 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.284 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.283 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.283 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.283 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.283 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.283 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.282 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.282 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.282 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.282 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.282 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.281 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.281 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.281 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.281 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.281 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.281 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.280 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.280 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.280 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.280 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.279 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.278 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.278 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.278 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.278 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.278 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.278 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.278 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.278 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.278 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.277 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.277 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.277 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.277 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.277 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.276 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.276 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.276 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.276 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.276 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.276 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.276 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.276 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.279 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.279 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.279 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.279 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.279 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.279 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.279 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.278 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.278 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.278 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.278 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.277 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.277 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.277 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.277 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.277 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.277 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.277 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.276 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.276 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.276 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.276 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.276 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.276 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.273 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.273 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.273 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.273 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.273 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.273 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.273 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.272 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.272 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.272 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.272 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.274 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.274 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.274 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.274 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.274 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.274 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.274 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.274 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.274 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.274 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.272 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.272 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.272 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.272 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.272 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.272 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.271 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.271 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.271 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.271 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.271 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.271 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.265 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.264 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.264 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.264 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.264 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.264 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.264 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.264 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.264 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.264 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.264 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.264 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.264 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.263 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.263 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.263 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.263 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.263 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.263 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.263 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.263 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.263 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.262 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.262 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.262 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.262 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.261 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.261 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.261 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.261 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.261 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.261 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.261 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.261 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.261 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.260 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.260 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.260 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.260 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.254 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.254 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.254 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.254 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.254 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.254 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.254 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.253 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.253 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.253 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.253 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.253 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.253 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.252 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.252 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.252 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.252 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.252 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.252 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.252 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.252 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.252 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.252 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.252 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.252 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.252 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.251 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.250 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.250 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.250 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.250 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.250 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.250 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.250 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.250 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.250 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.250 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.250 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.250 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.247 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.247 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.247 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.247 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.247 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.246 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.246 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.246 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.246 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.246 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.246 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.246 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.246 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.245 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.244 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.244 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.244 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.244 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.244 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.244 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.244 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.244 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.244 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.244 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.244 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.244 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.243 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.243 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.243 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.243 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.243 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.243 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.243 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.243 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.243 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.243 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.243 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.243 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.242 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.242 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.242 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.242 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.242 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.242 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.242 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.242 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.242 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.242 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.242 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.242 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.240 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.240 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.240 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.240 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.240 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.240 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.240 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.240 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.240 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.239 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.239 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.239 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.239 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.234 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.233 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.233 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.233 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.233 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.233 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.233 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.233 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.233 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.233 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.233 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.233 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.233 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.232 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.232 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.232 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.232 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.232 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.232 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.232 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.232 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.232 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.232 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.232 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.232 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.230 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.230 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.230 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.230 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.230 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.230 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.230 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.230 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.230 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.230 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.230 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.230 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.230 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.223 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.223 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.223 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.223 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.223 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.223 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.223 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.223 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.223 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.221 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.221 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.221 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.221 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.221 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.221 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.221 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.221 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.221 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.221 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.221 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.217 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.217 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.217 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.217 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.217 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.217 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.217 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.217 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.217 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.217 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.217 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.216 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.216 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.215 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.215 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.215 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.215 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.215 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.215 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.215 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.214 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.214 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.214 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.214 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.213 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.213 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.213 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.213 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.213 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.213 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.213 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.213 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.213 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.213 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.213 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.213 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.213 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.217 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.216 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.216 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.216 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.216 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.216 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.216 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.216 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.216 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.216 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.216 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.216 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.216 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.214 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.214 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.214 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.214 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.214 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.214 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.214 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.214 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.214 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.214 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.214 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.214 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.212 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.212 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.212 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.212 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.212 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.212 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.212 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.212 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.212 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.212 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.212 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.212 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.212 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.210 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.210 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.210 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.210 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.210 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.210 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.210 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.210 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.210 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.210 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.210 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.208 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.208 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.208 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.208 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.208 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.205 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.204 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.204 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.204 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.204 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.204 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.204 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.204 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.204 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.204 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.204 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.202 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.202 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.202 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.202 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.202 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.202 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.202 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.202 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.202 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.202 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.202 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.200 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.200 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.200 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.200 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.200 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.200 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.200 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.200 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.200 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.200 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.200 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.200 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.192 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.191 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.191 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.191 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.191 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.191 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.191 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.191 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.191 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.191 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.191 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.191 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.191 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.189 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.189 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.189 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.189 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.189 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.189 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.189 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.189 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.189 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.189 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.189 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.189 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.189 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.187 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.187 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.187 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.187 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.187 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.187 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.186 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.186 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.186 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.186 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.186 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.186 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.186 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.185 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.185 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.185 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.185 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.185 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.185 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.185 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.185 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.185 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.185 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.184 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.184 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.021 | access-switch log | script,info networka secondary-power-loss end |
| -1.997 | switch1 log | script,info networka secondary-power-loss end |
| -1.944 | switch2 log | script,info networka secondary-power-loss end |
| -0.188 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.188 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.187 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.187 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.187 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.187 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.187 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.187 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.187 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.187 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.187 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.187 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | secondary-reboot started in lab medium-mlag-rstp-access-root |
| 0.593 | state | lab state before the test, try 1: fail |
| 1.811 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.811 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.811 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.811 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.811 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.811 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.811 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.811 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.811 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.813 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.813 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.813 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.813 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.813 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.813 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.813 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.813 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.813 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.813 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.813 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.813 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.813 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.815 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.815 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.815 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.815 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.815 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.815 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.815 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.815 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.815 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.815 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.815 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.815 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.815 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.940 | state | lab state before the test, try 2: fail |
| 7.816 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.817 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.817 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.817 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.817 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.817 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.817 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.817 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.817 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.817 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.817 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.817 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.817 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.818 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.819 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.819 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.819 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.819 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.819 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.819 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.819 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.819 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.819 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.819 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.819 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.819 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.287 | state | lab state before the test, try 3: fail |
| 11.825 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.826 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.826 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.826 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.826 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.826 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.826 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.826 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.826 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.826 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.826 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.826 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.827 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.828 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.828 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.828 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.828 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.828 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.828 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.828 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.828 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.829 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.830 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.830 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.830 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.830 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.830 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.830 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.830 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.830 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.830 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.830 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.626 | state | lab state before the test, try 4: fail |
| 17.833 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.833 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.833 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.833 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.833 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.833 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.835 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.835 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.835 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.835 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.835 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.835 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.835 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.835 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.835 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.838 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.838 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.838 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.838 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.838 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.838 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.838 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.838 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.838 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.838 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.838 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.838 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.838 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.962 | state | lab state before the test, try 5: fail |
| 23.831 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.831 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.831 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.831 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.831 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.831 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.831 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.831 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.831 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.833 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.833 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.833 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.833 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.833 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.833 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.320 | state | lab state before the test, try 6: fail |
| 27.830 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.831 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.831 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.831 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.831 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.831 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.831 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.831 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.831 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.832 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.833 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.833 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.833 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.833 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.833 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.833 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.835 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.835 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.835 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.835 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.835 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.835 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.835 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.835 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.835 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.836 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.836 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.668 | state | lab state before the test, try 7: fail |
| 33.838 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.838 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.838 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.838 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.838 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.838 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.838 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.839 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.839 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.839 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.839 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.839 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.839 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.840 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.841 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.841 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.841 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.841 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.841 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.841 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.841 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.841 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.842 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.842 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.842 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.842 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.842 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.842 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.842 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.842 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.842 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.842 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.842 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.005 | state | lab state before the test, try 8: fail |
| 39.847 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.847 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.847 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.847 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.847 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.847 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.848 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.848 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.848 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.849 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.850 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.850 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.850 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.850 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.850 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.850 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.850 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.341 | state | lab state before the test, try 9: fail |
| 43.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.852 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.852 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.852 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.852 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.852 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.852 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.852 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.852 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.852 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.852 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.852 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.852 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.853 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.854 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.854 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.854 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.854 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.854 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.854 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.854 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.854 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.856 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.856 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.856 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.856 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.856 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.856 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.856 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.856 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.856 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.856 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.856 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.698 | state | lab state before the test, try 10: fail |
| 49.852 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.853 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.853 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.853 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.853 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.853 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.853 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.853 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.853 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.855 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.855 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.855 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.855 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.855 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.855 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.855 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.855 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.855 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.855 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.855 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.854 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.855 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.855 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.855 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.855 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.855 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.855 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.855 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.855 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.855 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.855 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.036 | state | lab state before the test, try 11: fail |
| 55.853 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.853 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.853 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.853 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.853 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.853 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.853 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.853 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.853 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.853 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.855 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.855 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.855 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.855 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.855 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.855 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.855 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.855 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.855 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.855 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.855 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.373 | state | lab state before the test, try 12: fail |
| 59.854 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.854 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.854 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.854 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.854 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.854 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.854 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.854 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.854 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.856 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.856 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.856 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.856 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.856 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.857 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.857 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.857 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.857 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.857 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.857 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.858 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.858 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.858 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.859 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.859 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.859 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.859 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.859 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.859 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.859 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.859 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.859 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.859 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.721 | state | lab state before the test, try 13: fail |
| 65.861 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.862 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.862 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.862 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.862 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.864 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.864 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.864 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.864 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.864 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.864 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.862 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.862 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.862 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.862 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.862 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.058 | state | lab state before the test, try 14: fail |
| 71.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.864 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.864 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.864 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.864 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.864 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.864 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.866 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.866 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.866 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.866 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.866 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.866 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.866 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.866 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.866 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.385 | state | lab state before the test, try 15: fail |
| 75.864 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.865 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.865 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.865 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.865 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.865 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.865 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.865 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.865 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.865 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.865 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.866 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.866 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.866 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.866 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.866 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.866 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.867 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.867 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.867 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.867 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.868 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.868 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.868 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.868 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.868 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.868 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.868 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.869 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.869 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.869 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.869 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.869 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.722 | state | lab state before the test, try 16: fail |
| 81.876 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.876 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.876 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.876 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.876 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.876 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.876 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.876 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.876 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.876 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.877 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.877 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.878 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.878 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.878 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.878 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.878 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.878 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.878 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.879 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.879 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.879 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.887 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.887 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.887 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.887 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.887 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.888 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.888 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.888 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.888 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.888 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.888 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.068 | state | lab state before the test, try 17: fail |
| 87.882 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.882 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.882 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.882 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.882 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.883 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.883 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.883 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.883 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.884 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.885 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.885 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.885 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.885 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.885 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.885 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.885 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.885 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.406 | state | lab state before the test, try 18: fail |
| 91.880 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.880 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.880 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.880 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.880 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.881 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.881 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.881 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.881 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.882 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.882 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.882 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.882 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.883 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.883 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.883 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.883 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.883 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.883 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.884 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.885 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.885 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.885 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.885 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.885 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.885 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.885 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.885 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.885 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.885 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.752 | state | lab state before the test, try 19: fail |
| 97.880 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.881 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.881 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.881 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.881 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.881 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.881 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.881 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.881 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.883 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.883 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.883 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.883 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.883 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.883 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.883 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.883 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.883 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.883 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.883 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.881 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.881 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.881 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.881 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.881 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.882 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.882 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.882 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.882 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.093 | state | lab state before the test, try 20: fail |
| 103.880 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.881 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.881 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.881 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.881 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.881 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.881 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.881 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.881 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.881 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.881 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.883 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.883 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.883 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.883 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.883 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.883 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.883 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.883 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.883 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.883 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.883 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.883 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.442 | state | lab state before the test, try 21: fail |
| 107.885 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.886 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.886 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.886 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.886 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.886 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.886 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.886 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.886 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.886 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.886 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.886 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.886 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.887 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.887 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.887 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.887 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.887 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.887 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.887 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.887 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.887 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.887 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.887 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.889 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.889 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.889 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.889 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.889 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.889 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.889 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.889 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.889 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.889 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.889 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.889 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.790 | state | lab state before the test, try 22: fail |
| 113.897 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.898 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.898 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.898 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.898 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.898 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.898 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.898 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.898 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.898 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.898 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.898 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.898 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.899 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.899 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.899 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.899 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.899 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.899 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.899 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.899 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.899 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.899 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.899 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.899 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.899 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.901 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.901 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.902 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.902 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.902 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.902 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.902 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.902 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.902 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.902 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.902 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.902 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.902 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.127 | state | lab state before the test, try 23: fail |
| 119.906 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.906 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.906 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.906 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.906 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.906 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.906 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.906 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.906 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.906 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.906 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.906 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.906 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.024 | access-switch log | script,info networka secondary-reboot end |
| 120.058 | switch1 log | script,info networka secondary-reboot end |
| 120.081 | switch2 log | script,info networka secondary-reboot end |
| 120.084 | switch log | marker 'networka secondary-reboot end' written on access-switch, switch1, switch2 |
