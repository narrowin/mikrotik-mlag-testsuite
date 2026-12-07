# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: access-switch bridge\_port: expected {"forwarding": true}, observed {"forwarding": false}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | unmeasured | unmeasured | error |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -373.478 | switch2 log | interface,info ether3 link down |
| -373.478 | switch2 log | interface,info ether4 link down |
| -373.298 | switch2 log | bridge,stp ether2:0  learning |
| -373.298 | switch2 log | bridge,stp ether2:0  forwarding |
| -373.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -373.298 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -373.298 | switch2 log | interface,info access-switch link up |
| -373.293 | switch2 log | interface,info host2 link up |
| -373.284 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -373.284 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -373.284 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -373.284 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.280 | switch2 log | bridge,stp host2:0  becomes Designated |
| -373.280 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.280 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -373.280 | switch2 log | bridge,stp host2:0  learning |
| -373.279 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -373.279 | switch2 log | bridge,stp host2:0  forwarding |
| -373.022 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.022 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.022 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -373.022 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.022 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.022 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.022 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -373.022 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -373.022 | switch1 log | bridge,stp access-switch:0  learning |
| -373.022 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -373.022 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.022 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -373.022 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -373.022 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -373.022 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -373.022 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -373.022 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.021 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.021 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -373.021 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -373.021 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -373.021 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -373.021 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.021 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -373.021 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -373.021 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -373.021 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -373.021 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -373.021 | access-switch log | bridge,stp ether4:0  learning |
| -373.021 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -373.020 | switch2 log | bridge,stp access-switch:0  learning |
| -373.020 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -373.020 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.020 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -373.020 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -373.020 | switch2 log | bridge,stp access-switch:0  forwarding |
| -373.020 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -373.020 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.020 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -373.020 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -373.020 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -373.020 | switch1 log | bridge,stp access-switch:0  forwarding |
| -373.020 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -373.020 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -373.020 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -373.020 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -373.020 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.020 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -373.020 | access-switch log | bridge,stp ether4:0  forwarding |
| -373.019 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -373.019 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -372.629 | switch2 log | ssh,critical SSH host key regenerated: SHA256:9XlFEg5+uyt/4CJL2TYQzJ/MOkoYzbl3KPbGWxXwzos= |
| -372.477 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -372.477 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -372.309 | switch1 log | ssh,critical SSH host key regenerated: SHA256:pnCMGe99mwPR4NGC7V20S7FwMxr2ZLoaAoRV3rG47Ao= |
| -372.267 | switch2 log | bridge,warning "bridge" peer failed to sync fdb: 02:00:00:21:01:02 vid: 0 - possible vlan misconfiguration |
| -372.045 | access-switch log | ssh,critical SSH host key regenerated: SHA256:C0fAYOVqMDaZ46kbIURwo02F5mcmi37Sxs9QFQFjf0M= |
| -371.295 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.295 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.295 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -371.054 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.054 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.054 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.054 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.054 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.054 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.054 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -371.054 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -371.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -371.054 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -371.054 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -371.054 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -370.623 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -370.623 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -370.293 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -370.293 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -369.052 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.052 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.052 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.052 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.052 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.052 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.052 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.052 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -369.052 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -369.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -369.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -369.052 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -369.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -367.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -367.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -367.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -367.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -367.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -365.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -365.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -365.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -365.047 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -365.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.052 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.051 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.051 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.051 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.051 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -363.051 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -363.051 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -363.051 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -363.051 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -363.051 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.049 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.049 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.049 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.049 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.049 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -361.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -361.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -361.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -361.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -361.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.047 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.047 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.047 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.047 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.047 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.047 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.047 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -359.047 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -359.047 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -359.047 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -359.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -359.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.052 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.052 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.052 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.052 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.052 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.052 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.052 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.052 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -357.052 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -357.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -357.052 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -357.052 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -357.052 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.050 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.050 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.050 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.050 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.050 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.050 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.049 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -355.049 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -355.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -355.049 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -355.049 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -355.049 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.051 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.051 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.051 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.051 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.051 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.051 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.050 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -353.050 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -353.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -353.050 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -353.050 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -353.050 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.049 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.048 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.048 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.048 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.048 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.048 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.048 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -351.048 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -351.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -351.048 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -351.048 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -351.048 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.046 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.046 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.046 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.046 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.046 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.046 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.046 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -349.046 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -349.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -349.046 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -349.046 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -349.046 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.045 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.045 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.045 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.045 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.045 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.045 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.044 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -347.044 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -347.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -347.044 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -347.044 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -347.044 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.043 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.042 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.042 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.042 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.042 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.042 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.042 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -345.042 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -345.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -345.042 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -345.042 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -345.042 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.040 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.040 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.040 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.040 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.040 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.040 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.040 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -343.040 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -343.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -343.040 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -343.040 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -343.040 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.035 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.035 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.035 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.035 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.035 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.035 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.034 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -341.034 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -341.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -341.034 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -341.034 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -341.034 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.033 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.032 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.032 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.032 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.032 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.032 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.032 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -339.032 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -339.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -339.032 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -339.032 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -339.032 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.028 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.028 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.028 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.028 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.028 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.028 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.027 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -337.027 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -337.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -337.027 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -337.027 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -337.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.026 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.025 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.025 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.025 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.025 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.025 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.025 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -335.025 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -335.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -335.025 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -335.025 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -335.025 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.024 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.023 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.023 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.023 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.023 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.023 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.023 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -333.023 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -333.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -333.023 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -333.023 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -333.023 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.016 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.016 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.016 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.016 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.016 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.016 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.015 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -331.015 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -331.015 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -331.015 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -331.015 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -331.015 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.015 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.014 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.014 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.014 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.014 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.014 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.014 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -329.014 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -329.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -329.014 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -329.014 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -329.014 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.012 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.012 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.012 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.012 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.012 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.012 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.012 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.012 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -327.012 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -327.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -327.012 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -327.012 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -327.012 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.010 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.010 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.010 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.010 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.010 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.010 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.010 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.009 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -325.009 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -325.009 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -325.009 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -325.009 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -325.009 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.008 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.007 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.007 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.007 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.007 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.007 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -323.007 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -323.007 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -323.007 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -323.007 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -323.007 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.008 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.007 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.007 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.007 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.007 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.007 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.007 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -321.007 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -321.007 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -321.007 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -321.007 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -321.007 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.005 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.005 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.005 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.005 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.005 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.005 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.005 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.005 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -319.005 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -319.005 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -319.005 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -319.005 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -319.005 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.003 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.003 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.003 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.003 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.003 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.003 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.003 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -317.003 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -317.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -317.003 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -317.003 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -317.003 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.002 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.002 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.002 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.002 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.002 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.002 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.002 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.001 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -315.001 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -315.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -315.001 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -315.001 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -315.001 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -313.000 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.999 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.999 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -312.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.999 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -312.999 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -312.999 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.999 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -312.999 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -312.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -312.999 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -312.999 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -312.999 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.997 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.997 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.997 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -310.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.997 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -310.997 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -310.997 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.997 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -310.997 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -310.997 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -310.997 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -310.997 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -310.997 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.995 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.995 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.995 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -308.995 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.995 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -308.995 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -308.995 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.994 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -308.994 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -308.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -308.994 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -308.994 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -308.994 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.993 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.993 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.993 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -306.993 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.993 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -306.993 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -306.993 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.993 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -306.993 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -306.993 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -306.993 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -306.993 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -306.993 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.985 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.984 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.984 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -304.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.984 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -304.984 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -304.984 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.984 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -304.984 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -304.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -304.984 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -304.984 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -304.984 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.983 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.983 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.983 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -302.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.983 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -302.983 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -302.983 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.982 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -302.982 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -302.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -302.982 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -302.982 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -302.982 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.981 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.981 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.981 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -300.981 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.981 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -300.980 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -300.980 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.980 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -300.980 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -300.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -300.980 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -300.980 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -300.980 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.979 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.979 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.979 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -298.979 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.979 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -298.979 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -298.979 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.979 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -298.979 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -298.979 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -298.978 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -298.978 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -298.978 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.977 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.976 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.976 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -296.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.976 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -296.976 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -296.976 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.976 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -296.976 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -296.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -296.976 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -296.976 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -296.976 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.974 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.974 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.974 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -294.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.974 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -294.974 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -294.974 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.974 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -294.974 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -294.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -294.974 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -294.974 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -294.974 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.967 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.967 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.967 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -292.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.967 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -292.967 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -292.967 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.967 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -292.967 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -292.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -292.967 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -292.967 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -292.967 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.965 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.965 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.965 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -290.965 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.965 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -290.965 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -290.965 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.965 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -290.965 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -290.965 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -290.965 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -290.965 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -290.965 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.960 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.960 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.960 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -288.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.960 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -288.960 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -288.960 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.960 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -288.960 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -288.960 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -288.960 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -288.960 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -288.960 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.958 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.958 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.958 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -286.958 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.958 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -286.958 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -286.958 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.958 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -286.958 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -286.958 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -286.958 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -286.958 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -286.958 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.956 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.956 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.956 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -284.956 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.956 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -284.956 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -284.956 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.955 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -284.955 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -284.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -284.955 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -284.955 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -284.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.956 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.955 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.955 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -282.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.955 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -282.955 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -282.955 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.955 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -282.955 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -282.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -282.955 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -282.955 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -282.955 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.954 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.953 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.953 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -280.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.953 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -280.953 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -280.953 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.953 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -280.953 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -280.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -280.953 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -280.953 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -280.953 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.951 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.951 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.951 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -278.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.951 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -278.951 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -278.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.951 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -278.951 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -278.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -278.951 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -278.951 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -278.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.951 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.951 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.951 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -276.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.951 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -276.951 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -276.951 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.951 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -276.951 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -276.951 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -276.951 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -276.950 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -276.950 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.949 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.949 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.949 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -274.949 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.949 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -274.949 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -274.949 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.948 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -274.948 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -274.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -274.948 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -274.948 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -274.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.951 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.950 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.950 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -272.950 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.950 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -272.950 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -272.950 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.950 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -272.950 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -272.950 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -272.950 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -272.950 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -272.950 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.948 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.948 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.948 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -270.948 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.948 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -270.948 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -270.948 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.948 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -270.948 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -270.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -270.948 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -270.948 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -270.948 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.946 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.946 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.946 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -268.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.946 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -268.946 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -268.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.946 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -268.946 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -268.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -268.946 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -268.946 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -268.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.947 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.946 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.946 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -266.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.946 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -266.946 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -266.946 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.946 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -266.946 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -266.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -266.946 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -266.946 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -266.946 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.944 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.944 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.944 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -264.944 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.944 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -264.944 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -264.944 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.944 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -264.944 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -264.944 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -264.944 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -264.944 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -264.944 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.942 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.942 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.942 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -262.942 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.942 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -262.942 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -262.942 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.942 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -262.942 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -262.942 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -262.942 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -262.942 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -262.942 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.940 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.940 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.940 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -260.940 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.940 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -260.940 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -260.940 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.939 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -260.939 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -260.939 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -260.939 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -260.939 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -260.939 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.938 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.937 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.937 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -258.937 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.937 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -258.937 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -258.937 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.937 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -258.937 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -258.937 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -258.937 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -258.937 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -258.937 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.935 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.935 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.935 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -256.935 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.935 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -256.935 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.935 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.935 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -256.935 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -256.935 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -256.935 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -256.935 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -256.935 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.933 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.933 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.933 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.933 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.933 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.933 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.933 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -254.933 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -254.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -254.933 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -254.933 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -254.933 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.931 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.931 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.931 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.931 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.931 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.931 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.930 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -252.930 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -252.930 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -252.930 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -252.930 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -252.930 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.928 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.928 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.928 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.928 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.928 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.928 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.927 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -250.927 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -250.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -250.927 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -250.927 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -250.927 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.926 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.925 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.925 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.925 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.925 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.925 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.925 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -248.925 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -248.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -248.925 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -248.925 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -248.925 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.923 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.923 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.923 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.923 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.923 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.923 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.923 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.923 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -246.923 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -246.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -246.923 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -246.923 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -246.923 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.916 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.915 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.915 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.915 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.915 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.915 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.915 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.915 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -244.915 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -244.915 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.915 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -244.915 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -244.915 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -244.620 | access-switch log | script,info networka access-uplink-member-loss end |
| -244.597 | switch1 log | script,info networka access-uplink-member-loss end |
| -244.567 | switch2 log | script,info networka access-uplink-member-loss end |
| -242.922 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.922 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.921 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.921 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.921 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.921 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.921 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.921 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -242.921 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -242.921 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -242.921 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -242.921 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -242.921 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.915 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.915 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.915 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.915 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.915 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.915 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.915 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.915 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -240.915 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -240.915 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -240.915 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -240.915 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -240.915 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.913 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.913 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.913 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.913 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.913 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.913 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.913 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -238.913 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -238.913 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -238.913 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -238.913 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -238.913 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.910 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.909 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.909 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.909 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.909 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.909 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.909 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.909 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -236.909 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -236.909 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -236.909 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -236.909 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -236.909 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.907 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.907 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.907 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.907 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.907 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.907 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.907 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -234.907 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -234.907 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -234.907 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -234.907 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -234.907 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.905 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.905 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.905 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.905 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.905 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.905 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.905 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.905 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -232.905 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -232.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -232.905 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -232.905 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -232.905 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.904 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.903 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.903 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.903 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.903 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.903 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.903 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -230.903 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -230.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -230.903 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -230.903 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -230.903 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.902 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.901 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.901 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.901 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.901 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.901 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.901 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.901 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -228.901 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -228.901 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -228.901 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -228.901 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -228.901 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.902 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.902 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.902 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.902 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.902 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.902 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.902 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.901 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -226.901 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -226.901 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -226.901 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -226.901 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -226.901 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.895 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.894 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.894 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.894 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.894 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.894 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.894 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.894 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -224.894 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -224.894 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -224.894 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -224.894 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -224.894 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.892 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.892 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.892 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.892 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.892 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.892 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.892 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -222.892 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -222.892 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -222.892 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -222.892 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -222.892 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.887 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.887 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.887 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.887 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.887 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.886 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.886 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.886 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -220.886 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -220.886 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -220.886 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -220.886 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -220.886 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.885 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.884 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.884 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.884 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.884 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.884 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.884 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.884 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -218.884 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -218.884 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -218.884 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -218.884 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -218.884 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.882 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.882 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.882 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.882 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.882 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.882 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.882 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -216.882 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -216.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -216.882 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -216.882 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -216.882 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.880 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.880 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.880 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.880 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.880 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.880 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.880 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -214.880 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -214.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -214.880 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -214.880 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -214.880 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.878 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.878 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.878 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.878 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.878 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.878 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.878 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -212.878 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -212.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -212.878 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -212.878 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -212.878 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.878 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.877 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.877 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.877 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.877 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -210.877 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.877 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -210.877 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.877 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.877 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -210.877 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -210.877 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -210.877 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.874 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.873 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.873 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.873 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.873 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.873 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.873 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.873 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -208.873 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -208.873 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -208.873 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -208.873 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -208.873 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.872 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.872 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.872 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.872 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.872 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.872 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.872 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -206.872 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -206.872 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -206.872 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -206.872 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -206.872 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.867 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.867 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.867 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.867 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.867 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.867 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.867 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -204.867 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -204.867 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -204.867 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -204.866 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -204.866 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.865 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.864 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.864 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.864 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.864 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.864 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.864 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -202.864 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -202.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -202.864 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -202.864 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -202.864 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.863 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.862 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.862 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.862 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.862 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.862 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.862 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -200.862 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -200.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -200.862 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -200.862 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -200.862 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.857 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.857 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.857 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.857 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.857 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.857 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.857 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.856 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -198.856 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -198.856 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -198.856 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -198.856 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -198.856 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.855 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.854 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.854 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.854 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.854 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.854 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -196.854 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -196.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -196.854 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -196.854 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -196.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.855 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.855 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.855 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.855 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.855 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.855 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.854 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -194.854 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -194.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -194.854 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -194.854 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -194.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.861 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.861 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.861 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.861 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.861 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.861 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.861 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.860 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -192.860 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -192.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -192.860 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -192.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -192.860 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.859 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.858 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.858 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.858 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.858 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.858 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.858 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.858 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -190.858 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -190.858 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -190.858 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -190.858 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -190.858 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.857 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.856 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.856 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.856 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.856 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.856 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -188.856 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -188.856 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -188.856 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -188.856 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -188.856 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.855 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.854 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.854 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.854 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.854 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.854 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.854 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -186.854 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -186.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -186.854 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -186.854 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -186.854 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.852 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.852 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.852 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.852 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.852 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.852 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.852 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.852 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -184.852 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -184.852 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -184.852 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -184.852 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -184.852 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.851 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.850 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.850 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.850 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.850 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.850 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.850 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -182.850 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -182.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -182.850 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -182.850 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -182.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.848 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.848 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.848 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.848 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.848 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.848 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -180.848 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -180.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -180.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -180.848 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -180.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.843 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.842 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.842 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.842 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.842 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.842 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -178.842 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -178.842 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -178.842 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -178.842 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -178.842 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.848 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.848 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.848 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.848 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.848 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.848 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.847 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -176.847 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -176.847 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -176.847 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -176.847 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -176.847 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.846 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.846 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.846 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.846 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.846 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.846 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.846 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.846 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -174.846 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -174.846 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -174.846 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -174.846 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -174.846 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.844 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.844 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.844 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.844 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.844 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.843 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.843 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.843 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -172.843 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -172.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -172.843 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -172.843 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -172.843 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.842 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.842 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.842 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.842 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.842 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.841 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -170.841 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -170.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -170.841 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -170.841 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -170.841 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.840 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.840 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.840 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.840 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.840 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.840 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.840 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.840 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -168.840 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -168.840 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -168.840 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -168.840 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -168.840 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.831 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.831 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.831 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.831 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.831 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.831 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.831 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -166.831 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -166.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -166.831 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -166.831 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -166.831 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.829 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.829 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.829 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.829 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.829 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.829 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.829 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.829 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -164.829 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -164.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -164.829 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -164.829 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -164.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.824 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.824 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.824 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.824 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.824 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.824 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -162.824 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -162.824 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -162.824 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -162.824 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -162.824 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.823 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.823 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.823 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.823 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.823 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.823 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.823 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -160.823 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -160.823 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -160.823 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -160.823 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -160.823 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.822 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.821 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.821 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.821 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.821 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.821 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.821 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.821 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -158.821 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -158.821 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -158.821 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -158.821 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -158.821 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.812 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.811 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.811 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.811 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.811 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.811 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.811 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -156.811 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -156.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -156.811 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -156.811 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -156.811 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.810 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.810 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.810 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.810 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.810 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.810 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.810 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.810 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -154.810 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -154.810 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -154.810 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -154.810 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -154.810 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.808 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.807 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.807 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.807 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.807 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.807 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.807 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -152.807 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -152.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -152.807 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -152.807 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -152.807 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.809 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.809 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.809 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.809 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.809 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.809 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.808 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -150.808 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -150.808 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -150.808 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -150.808 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -150.808 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.807 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.806 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.806 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.806 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.806 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.806 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -148.806 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -148.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -148.806 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -148.806 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -148.806 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.804 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.804 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.804 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.804 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -146.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -146.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -146.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -146.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -146.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.804 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -144.804 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -144.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -144.804 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -144.804 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -144.804 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.803 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.802 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.802 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.802 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.802 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.802 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.802 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -142.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -142.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -142.802 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -142.802 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -142.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.805 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.805 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.805 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.805 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.805 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.805 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -140.805 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -140.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -140.805 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -140.805 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -140.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.803 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.803 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.803 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.803 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.803 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.803 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -138.803 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -138.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -138.803 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -138.803 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -138.803 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.801 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.801 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.801 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.801 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.801 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.801 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -136.801 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -136.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -136.801 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -136.801 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -136.801 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.794 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.793 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.793 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.793 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.793 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.793 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.793 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -134.793 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -134.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -134.793 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -134.793 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -134.793 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.791 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.791 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.791 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.791 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.791 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.791 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.791 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -132.791 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -132.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -132.791 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -132.791 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -132.791 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.790 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.790 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.790 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.790 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.790 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.790 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.789 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -130.789 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -130.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -130.789 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -130.789 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -130.789 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.782 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.782 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.782 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.782 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.782 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.782 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.782 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.781 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -128.781 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -128.781 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -128.781 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -128.781 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -128.781 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.781 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.780 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.780 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.780 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.780 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.780 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.780 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -126.780 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -126.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -126.780 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -126.780 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -126.780 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.774 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.774 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.774 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.774 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.774 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.774 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.774 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -124.774 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -124.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -124.774 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -124.774 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -124.774 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -123.176 | access-switch log | script,info networka baseline end |
| -123.132 | switch1 log | script,info networka baseline end |
| -123.097 | switch2 log | script,info networka baseline end |
| -122.772 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.772 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.772 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.772 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.772 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.772 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.772 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -122.772 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -122.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -122.772 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -122.772 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -122.772 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.778 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.778 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.778 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.778 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.778 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.778 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.777 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -120.777 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -120.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -120.777 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -120.777 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -120.777 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.776 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.776 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.776 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.776 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.776 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.776 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.775 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -118.775 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -118.775 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -118.775 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -118.775 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -118.775 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.774 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.773 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.773 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.773 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.773 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.773 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.773 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.773 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -116.773 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -116.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -116.773 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -116.773 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -116.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.774 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.773 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.773 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.773 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.773 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.773 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.773 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.773 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -114.773 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -114.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -114.773 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -114.773 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -114.773 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.771 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.771 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.771 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.771 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.771 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.771 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.771 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.771 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -112.771 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -112.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -112.771 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -112.771 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -112.771 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.770 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.770 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.770 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.770 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.770 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.770 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.770 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -110.770 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -110.770 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -110.770 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -110.770 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -110.770 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.769 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.768 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.768 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.768 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.768 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.768 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.768 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.768 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -108.768 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -108.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -108.768 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -108.768 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -108.768 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.766 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.766 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.766 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.766 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.766 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.766 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.766 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -106.766 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -106.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -106.766 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -106.766 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -106.766 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.763 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.763 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.763 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.763 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.763 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.763 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.763 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.762 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -104.762 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -104.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -104.762 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -104.762 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -104.762 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.761 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.761 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.761 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.761 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.761 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.761 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.761 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.760 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -102.760 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -102.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -102.760 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -102.760 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -102.760 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.759 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.759 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.759 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.759 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.759 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.759 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.759 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -100.759 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -100.759 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -100.759 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -100.759 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -100.759 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.755 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.755 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.755 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.755 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.755 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.755 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -98.755 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -98.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -98.755 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -98.755 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -98.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.753 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.753 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.753 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.753 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.753 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.753 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -96.753 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -96.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -96.753 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -96.753 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -96.753 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.751 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.750 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.750 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -94.750 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -94.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -94.750 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -94.750 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -94.750 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.758 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.757 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.757 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.757 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.757 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.757 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.757 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -92.757 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -92.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -92.757 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -92.757 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -92.757 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.756 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.755 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.755 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.755 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.755 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.755 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.755 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -90.755 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -90.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -90.755 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -90.755 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -90.755 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.751 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.751 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.751 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.751 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.751 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -88.751 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -88.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -88.751 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -88.751 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -88.751 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.750 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.750 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.750 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.750 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.749 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -86.749 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -86.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -86.749 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -86.749 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -86.749 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.748 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.748 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.748 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.748 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.748 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.747 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.747 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.747 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -84.747 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -84.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -84.747 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -84.747 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -84.747 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.742 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.741 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.741 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.741 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.741 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.741 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.741 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -82.741 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -82.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -82.741 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -82.741 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -82.741 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.740 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.739 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.739 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.739 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.739 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.739 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -80.739 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -80.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -80.739 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -80.739 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -80.739 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.737 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.737 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.737 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.737 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.737 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.737 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.737 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -78.737 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -78.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -78.737 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -78.737 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -78.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.731 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.730 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.730 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.730 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.730 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -76.730 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -76.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -76.730 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -76.730 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -76.730 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.729 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.728 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.728 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.728 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.728 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.728 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.728 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -74.728 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -74.728 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -74.728 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -74.728 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -74.728 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.724 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.723 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.723 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.723 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.723 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.723 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.723 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.723 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -72.723 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -72.723 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -72.723 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -72.723 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -72.723 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.722 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.721 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.721 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.721 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.721 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.721 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -70.721 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -70.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -70.721 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -70.721 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -70.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.720 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.719 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.719 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.719 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.719 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.719 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.719 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -68.719 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -68.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -68.719 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -68.719 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -68.719 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.717 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.717 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.717 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.717 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.717 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.717 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -66.717 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -66.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -66.717 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -66.717 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -66.717 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.715 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.715 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.715 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.715 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.715 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.715 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -64.715 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -64.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -64.715 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -64.715 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -64.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.713 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.713 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.713 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.713 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.713 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.713 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.713 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.712 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -62.712 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -62.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -62.712 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -62.712 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -62.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.716 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.716 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.716 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.716 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.716 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.715 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -60.715 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -60.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -60.715 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -60.715 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -60.715 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.714 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.713 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.713 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.713 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.713 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.713 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.713 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.713 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -58.713 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -58.713 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -58.713 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -58.713 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -58.713 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.717 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.717 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.717 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.717 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.717 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.717 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.716 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -56.716 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -56.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -56.716 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -56.716 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -56.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.715 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.715 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.715 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.715 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.715 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.715 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.714 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -54.714 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -54.714 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -54.714 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -54.714 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -54.714 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.713 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.712 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.712 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.712 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.712 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.712 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -52.712 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -52.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -52.712 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -52.712 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -52.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.717 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.716 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.716 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.716 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.716 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.716 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -50.716 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -50.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -50.716 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -50.716 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -50.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.714 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.714 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.714 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.714 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.714 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.714 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.714 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.714 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -48.714 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -48.714 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -48.714 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -48.714 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -48.714 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.712 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.712 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.712 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.712 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.712 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.712 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -46.712 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -46.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -46.712 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -46.711 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -46.711 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.713 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.713 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.713 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.713 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.713 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.713 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.713 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.712 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -44.712 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -44.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -44.712 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -44.712 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -44.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.711 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.711 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.711 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.711 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.711 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.710 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -42.710 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -42.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -42.710 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -42.710 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -42.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.718 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.718 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.718 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.718 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.718 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.718 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -40.718 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -40.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -40.718 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -40.718 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -40.718 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.716 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.716 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.716 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.716 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.716 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.716 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.716 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -38.716 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -38.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -38.716 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -38.716 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -38.716 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.714 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.714 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.714 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.714 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.714 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.714 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.714 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.714 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -36.714 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -36.714 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -36.714 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -36.714 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -36.714 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.713 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.712 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.712 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.712 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.712 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.712 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -34.712 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -34.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -34.712 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -34.712 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -34.712 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.710 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.710 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.710 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.710 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.710 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.710 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.710 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.710 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -32.710 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -32.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -32.710 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -32.710 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -32.710 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.709 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.708 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.708 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.708 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.708 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.708 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.708 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.708 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -30.708 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -30.708 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -30.708 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -30.708 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -30.708 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.699 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.699 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.699 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.699 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.699 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.698 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.698 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.698 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -28.698 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -28.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -28.698 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -28.698 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -28.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.697 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.696 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.696 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.696 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.696 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.696 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.696 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.696 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -26.696 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -26.696 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -26.696 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -26.696 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -26.696 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.692 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.691 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.691 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.691 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.691 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.691 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.691 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -24.691 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -24.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -24.691 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -24.691 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -24.691 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.689 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.689 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.689 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.689 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.689 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.689 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.689 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -22.689 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -22.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -22.689 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -22.689 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -22.689 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.688 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.687 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.687 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.687 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.687 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.687 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.687 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.687 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -20.687 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -20.687 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -20.687 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -20.687 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -20.687 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.679 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.678 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.678 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.678 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.678 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.678 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -18.678 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -18.678 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -18.678 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -18.678 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -18.678 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.676 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.676 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.676 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.676 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.676 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.676 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.676 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -16.676 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -16.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -16.676 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -16.676 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -16.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.674 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.674 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.674 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.674 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.674 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.674 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -14.674 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -14.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -14.674 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -14.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -14.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.676 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.675 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.675 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.675 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.675 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.675 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.675 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.675 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.675 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -12.675 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -12.675 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -12.675 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.675 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.673 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.673 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.673 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.673 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.673 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.673 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.673 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.678 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.677 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.677 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.677 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.677 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.677 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.677 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.677 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.677 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.677 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.677 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.677 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.677 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.675 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.675 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.675 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.675 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.675 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.675 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.675 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.675 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.675 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.675 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.675 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.675 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.675 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.673 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.673 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.673 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.673 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.673 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.673 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.673 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.673 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.669 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.668 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.668 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.668 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.668 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.668 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.668 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.668 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.668 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.668 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.668 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.668 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.485 | access-switch log | script,info networka primary-power-loss end |
| -1.452 | switch1 log | script,info networka primary-power-loss end |
| -1.410 | switch2 log | script,info networka primary-power-loss end |
| -0.663 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.662 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.662 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.662 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.662 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.662 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.662 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.662 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.662 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.662 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.662 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.662 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | primary-reboot started in lab medium-mlag-rstp-access-root |
| 0.561 | state | lab state before the test, try 1: fail |
| 1.340 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.341 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.341 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.341 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.341 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.341 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.341 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.341 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.341 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.341 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.342 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.342 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.342 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.342 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.342 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.342 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.342 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.342 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.342 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.342 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.342 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.342 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.342 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.344 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.344 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.344 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.344 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.344 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.345 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.345 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.345 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.345 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.915 | state | lab state before the test, try 2: fail |
| 7.345 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.345 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.345 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.345 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.345 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.348 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.348 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.348 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.348 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.259 | state | lab state before the test, try 3: fail |
| 11.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.347 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.349 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.349 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.349 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.349 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.351 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.351 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.351 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.351 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.351 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.352 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.352 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.352 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.352 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.592 | state | lab state before the test, try 4: fail |
| 17.346 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.346 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.346 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.346 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.346 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.346 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.347 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.348 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.349 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.349 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.349 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.349 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.350 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.351 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.351 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.351 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.351 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.351 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.351 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.351 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.351 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.351 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.351 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.915 | state | lab state before the test, try 5: fail |
| 23.345 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.345 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.345 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.345 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.345 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.348 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.348 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.348 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.348 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.250 | state | lab state before the test, try 6: fail |
| 27.343 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.343 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.343 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.343 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.343 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.343 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.343 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.343 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.343 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.343 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.343 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.345 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.345 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.345 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.345 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.345 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.345 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.345 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.345 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.345 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.348 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.348 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.348 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.348 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.594 | state | lab state before the test, try 7: fail |
| 33.344 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.344 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.344 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.344 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.344 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.344 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.344 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.344 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.344 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.344 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.344 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.346 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.347 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.347 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.347 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.347 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.347 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.347 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.348 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.349 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.349 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.349 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.349 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.349 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.349 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.349 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.917 | state | lab state before the test, try 8: fail |
| 39.345 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.345 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.345 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.345 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.345 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.345 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.346 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.346 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.346 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.346 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.346 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.347 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.347 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.347 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.347 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.347 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.348 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.348 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.348 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.348 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.348 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.253 | state | lab state before the test, try 9: fail |
| 43.349 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.349 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.349 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.349 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.350 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.350 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.350 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.350 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.350 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.350 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.350 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.350 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.350 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.351 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.352 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.352 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.352 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.352 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.352 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.352 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.352 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.352 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.352 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.352 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.354 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.354 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.354 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.354 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.354 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.354 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.354 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.354 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.354 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.354 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.354 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.597 | state | lab state before the test, try 10: fail |
| 49.362 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.362 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.362 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.362 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.362 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.362 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.362 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.362 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.362 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.362 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.362 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.363 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.363 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.363 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.363 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.363 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.363 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.363 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.363 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.363 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.363 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.363 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.365 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.365 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.365 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.365 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.365 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.366 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.366 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.366 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.366 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.366 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.932 | state | lab state before the test, try 11: fail |
| 55.373 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.373 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.373 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.373 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.373 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.373 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.373 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.373 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.373 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.373 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.373 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.375 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.375 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.375 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.375 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.375 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.375 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.279 | state | lab state before the test, try 12: fail |
| 59.374 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.374 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.374 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.374 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.374 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.374 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.374 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.374 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.374 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.374 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.374 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.376 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.376 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.376 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.376 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.376 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.376 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.376 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.376 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.378 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.378 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.378 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.378 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.378 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.378 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.379 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.379 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.379 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.379 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.379 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.631 | state | lab state before the test, try 13: fail |
| 65.380 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.380 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.380 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.380 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.380 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.381 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.381 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.381 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.381 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.381 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.381 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.381 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.382 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.383 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.383 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.383 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.383 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.383 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.383 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.384 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.384 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.384 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.384 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.384 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.384 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.384 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.384 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.384 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.384 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.385 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.385 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.985 | state | lab state before the test, try 14: fail |
| 71.392 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.392 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.392 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.392 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.392 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.392 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.392 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.392 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.392 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.392 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.392 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.393 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.393 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.393 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.393 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.393 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.394 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.394 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.394 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.394 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.394 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.394 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.394 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.330 | state | lab state before the test, try 15: fail |
| 75.396 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.397 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.397 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.397 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.397 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.397 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.397 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.397 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.397 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.399 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.399 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.399 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.399 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.399 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.399 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.399 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.401 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.401 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.401 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.401 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.401 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.401 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.401 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.401 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.401 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.673 | state | lab state before the test, try 16: fail |
| 81.398 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.398 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.398 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.398 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.398 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.398 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.398 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.399 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.399 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.399 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.399 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.400 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.400 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.400 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.400 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.401 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.401 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.401 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.401 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.401 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.401 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.402 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.403 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.403 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.403 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.403 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.403 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.403 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.403 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.403 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.403 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.403 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.027 | state | lab state before the test, try 17: fail |
| 87.397 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.397 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.397 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.397 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.397 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.397 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.397 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.397 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.397 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.397 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.399 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.399 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.399 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.399 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.399 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.399 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.400 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.400 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.370 | state | lab state before the test, try 18: fail |
| 91.400 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.400 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.400 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.400 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.400 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.400 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.400 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.400 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.400 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.400 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.400 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.400 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.402 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.402 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.402 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.402 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.402 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.402 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.403 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.403 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.403 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.403 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.403 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.403 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.404 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.404 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.404 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.404 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.404 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.404 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.404 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.404 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.404 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.404 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.404 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.404 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.714 | state | lab state before the test, try 19: fail |
| 97.411 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.411 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.411 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.411 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.411 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.411 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.411 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.411 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.411 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.411 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.413 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.414 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.414 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.414 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.414 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.414 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.414 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.414 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.414 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.414 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.414 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.415 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.415 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.415 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.415 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.415 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.415 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.415 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.415 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.415 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.415 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.057 | state | lab state before the test, try 20: fail |
| 103.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.419 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.420 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.420 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.420 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.420 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.420 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.422 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.422 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.422 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.422 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.422 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.422 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.422 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.422 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.422 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.422 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.392 | state | lab state before the test, try 21: fail |
| 107.419 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.419 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.419 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.419 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.419 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.419 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.419 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.419 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.421 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.421 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.421 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.421 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.421 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.421 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.421 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.421 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.421 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.421 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.421 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.421 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.423 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.423 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.424 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.424 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.725 | state | lab state before the test, try 22: fail |
| 113.421 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.421 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.421 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.421 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.421 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.421 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.421 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.422 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.422 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.422 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.422 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.422 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.424 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.424 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.424 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.424 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.424 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.424 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.424 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.424 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.425 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.426 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.426 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.426 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.426 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.426 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.049 | state | lab state before the test, try 23: fail |
| 119.433 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.434 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.434 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.434 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.434 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.434 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.434 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.434 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.434 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.434 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.434 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.000 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.020 | access-switch log | script,info networka primary-reboot end |
| 120.063 | switch1 log | script,info networka primary-reboot end |
| 120.095 | switch2 log | script,info networka primary-reboot end |
| 120.098 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
