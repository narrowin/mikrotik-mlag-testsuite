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
| -12.515 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -12.515 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -12.515 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -12.515 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.513 | access-switch log | bridge,stp ether4:0  becomes Designated |
| -12.513 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| -12.513 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_LEARN |
| -12.513 | access-switch log | bridge,stp ether4:0  learning |
| -12.513 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_FORWARD |
| -12.513 | access-switch log | bridge,stp ether4:0  forwarding |
| -12.443 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.443 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -12.442 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -12.442 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -12.442 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -12.442 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -12.442 | switch1 log | bridge,stp host2:0  becomes Designated |
| -12.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -12.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -12.442 | switch1 log | bridge,stp host2:0  learning |
| -12.442 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -12.442 | switch1 log | bridge,stp host2:0  forwarding |
| -11.966 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -11.966 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -11.944 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -11.944 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -11.944 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -11.944 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -11.944 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -11.943 | switch2 log | bridge,stp host2:0  becomes Designated |
| -11.943 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.943 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -11.943 | switch2 log | bridge,stp host2:0  learning |
| -11.943 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -11.943 | switch2 log | bridge,stp host2:0  forwarding |
| -10.537 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.537 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.537 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.537 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -10.537 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.537 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.537 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.537 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -10.537 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -10.536 | switch1 log | bridge,stp access-switch:0  learning |
| -10.536 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -10.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -10.536 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -10.536 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.536 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -10.536 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.536 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -10.536 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -10.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -10.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -10.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.536 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -10.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -10.536 | switch2 log | bridge,stp access-switch:0  learning |
| -10.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| -10.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -10.535 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -10.535 | switch1 log | bridge,stp access-switch:0  forwarding |
| -10.535 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -10.535 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.535 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -10.535 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -10.535 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.534 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -10.534 | switch2 log | bridge,stp access-switch:0  forwarding |
| -10.534 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -10.534 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -10.534 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -10.534 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -10.534 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -10.474 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.474 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -10.474 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -9.473 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -8.982 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -8.531 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.531 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.531 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.531 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.531 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.531 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.531 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.531 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -8.531 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.531 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -8.530 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -8.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.530 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -8.480 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -8.480 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.480 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 20000 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 256(1) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -8.480 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -7.980 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -6.528 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.527 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.527 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.527 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.527 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -6.527 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -6.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.527 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -6.527 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -6.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -6.527 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.526 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.525 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -4.525 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -4.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.525 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -4.525 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -4.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -4.525 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.524 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.524 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.523 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.523 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.523 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.523 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -2.523 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -2.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.523 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -2.523 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -2.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -2.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.522 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.521 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.521 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.521 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.521 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.521 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| -0.521 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.521 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.521 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.520 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.520 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | access-uplink-member-loss started in lab medium-mlag-rstp-access-root |
| 0.778 | state | lab state before the test, try 1: fail |
| 1.482 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.482 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.482 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.482 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.482 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.482 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 1.482 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.482 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.483 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.483 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.483 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.484 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.484 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.484 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.484 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 3.484 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.484 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.484 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.484 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.486 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.487 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 5.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.104 | state | lab state before the test, try 2: fail |
| 7.492 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.492 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.492 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.492 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.492 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.492 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 7.493 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.493 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.493 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.493 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.494 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.494 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.494 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.494 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.495 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 9.495 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.495 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.495 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.441 | state | lab state before the test, try 3: fail |
| 11.495 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.495 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.495 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.495 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.495 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.495 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.496 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 11.496 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.496 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.496 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.498 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.498 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.498 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.498 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.498 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 13.498 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.498 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.498 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.498 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 15.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.769 | state | lab state before the test, try 4: fail |
| 17.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.497 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.497 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.497 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.497 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.497 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.497 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 17.497 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.497 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.497 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.499 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 19.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.499 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.501 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 21.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.501 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.100 | state | lab state before the test, try 5: fail |
| 23.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 23.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.499 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.501 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.501 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 25.501 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.501 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.437 | state | lab state before the test, try 6: fail |
| 27.494 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.494 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.494 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.494 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.494 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 27.494 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.494 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.495 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.495 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.495 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.496 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.496 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.496 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.496 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.496 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.496 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.497 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 29.497 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.497 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.497 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.498 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.499 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 31.499 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 31.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.499 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 31.499 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 31.499 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.773 | state | lab state before the test, try 7: fail |
| 33.499 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.499 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.499 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.499 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.499 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.499 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 33.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 33.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.500 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 33.500 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 33.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.500 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.501 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.501 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.501 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.501 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.501 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.502 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 35.502 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 35.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.502 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 35.502 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 35.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 35.502 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.503 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.503 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.503 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 37.503 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 37.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.503 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 37.503 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 37.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 37.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.109 | state | lab state before the test, try 8: fail |
| 39.510 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.510 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.510 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.510 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.510 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.510 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.511 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 39.511 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 39.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.511 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 39.511 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 39.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 39.511 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.512 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.512 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.512 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.512 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.512 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.512 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.513 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 41.513 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 41.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.513 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 41.513 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 41.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.457 | state | lab state before the test, try 9: fail |
| 43.514 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.514 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.514 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.514 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.514 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.515 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 43.515 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 43.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.515 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 43.515 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 43.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 43.515 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.516 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.517 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.517 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.517 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.517 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.517 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.517 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 45.517 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 45.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.517 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 45.517 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 45.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 45.517 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.518 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.519 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.519 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.519 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.519 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.519 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.519 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 47.519 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 47.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.519 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 47.519 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 47.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 47.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.814 | state | lab state before the test, try 10: fail |
| 49.522 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.522 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.522 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.522 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.522 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.522 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.522 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 49.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 49.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.522 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 49.522 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 49.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.522 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.524 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.524 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.524 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.524 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.524 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.524 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 51.524 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 51.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.524 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 51.524 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 51.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 51.524 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.525 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.526 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.526 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.526 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 53.526 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 53.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.526 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 53.526 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 53.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 53.526 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.152 | state | lab state before the test, try 11: fail |
| 55.531 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.532 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.532 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.532 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.532 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.532 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 55.532 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 55.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.532 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 55.532 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 55.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 55.532 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.533 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.533 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.533 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.533 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.533 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.533 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.533 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 57.533 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 57.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.533 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 57.533 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 57.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.533 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.489 | state | lab state before the test, try 12: fail |
| 59.541 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.542 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.542 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.542 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.542 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.542 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.542 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 59.542 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 59.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.542 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 59.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 59.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 59.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.543 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.543 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.543 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.543 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.543 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.543 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.543 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 61.543 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 61.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.543 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 61.543 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 61.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 61.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.545 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.545 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.545 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 63.546 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 63.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.546 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 63.546 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 63.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 63.546 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.838 | state | lab state before the test, try 13: fail |
| 65.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.547 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.547 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.547 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 65.547 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 65.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.547 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 65.547 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 65.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 65.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.550 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 67.550 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 67.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.550 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 67.550 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 67.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 67.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.551 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.551 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.551 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.552 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 69.552 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 69.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.552 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 69.552 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 69.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 69.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.186 | state | lab state before the test, try 14: fail |
| 71.545 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.545 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.545 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 71.545 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 71.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.545 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 71.545 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 71.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 71.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.547 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.547 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.547 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.547 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 73.547 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 73.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.547 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 73.547 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 73.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 73.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.525 | state | lab state before the test, try 15: fail |
| 75.544 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.545 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.545 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.545 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.545 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.545 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.545 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 75.545 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 75.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.545 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 75.545 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 75.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.545 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.546 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.547 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.547 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.547 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.547 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 77.547 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 77.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.547 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 77.547 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 77.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 77.547 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 79.550 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 79.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.550 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 79.550 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 79.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.550 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.881 | state | lab state before the test, try 16: fail |
| 81.548 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.549 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.549 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.549 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.549 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.549 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 81.549 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 81.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.549 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 81.549 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 81.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 81.549 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.551 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.551 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.551 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.551 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.551 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 83.551 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 83.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.551 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 83.551 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 83.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 83.551 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.552 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.553 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.553 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.553 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.553 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.553 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.553 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.553 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.553 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 85.553 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 85.553 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.553 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 85.553 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 85.553 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 85.553 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.208 | state | lab state before the test, try 17: fail |
| 87.558 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.558 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.558 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.558 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.558 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.558 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.558 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.558 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.558 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 87.558 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 87.558 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.558 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 87.558 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 87.558 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 87.558 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.560 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.560 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.560 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.560 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.560 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.560 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.561 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 89.561 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 89.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.561 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 89.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 89.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 89.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.546 | state | lab state before the test, try 18: fail |
| 91.561 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.561 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.561 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.561 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.561 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.561 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.562 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 91.562 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 91.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.562 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 91.562 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 91.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 91.562 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.562 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.563 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.563 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.563 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.563 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.563 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.563 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.563 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.563 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 93.563 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 93.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.563 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 93.563 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 93.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.565 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.565 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.565 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.565 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 95.565 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 95.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.565 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 95.565 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 95.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 95.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.902 | state | lab state before the test, try 19: fail |
| 97.565 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.565 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.565 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.565 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.565 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 97.565 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 97.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.565 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 97.565 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 97.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 97.565 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.567 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.567 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.567 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.567 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.567 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.567 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.568 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 99.568 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 99.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.568 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 99.568 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 99.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 99.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.569 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.570 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 101.570 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 101.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.570 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 101.570 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 101.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 101.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.250 | state | lab state before the test, try 20: fail |
| 103.570 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.570 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.570 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.570 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.570 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.570 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 103.570 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 103.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.570 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 103.570 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 103.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 103.570 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.572 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.572 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.572 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.572 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.572 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.572 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.572 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.572 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.572 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 105.572 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 105.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.572 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 105.572 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 105.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 105.572 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.578 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.578 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.578 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.578 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.578 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.578 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.579 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 107.579 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 107.579 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.579 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 107.579 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 107.579 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.579 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.587 | state | lab state before the test, try 21: fail |
| 109.580 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.580 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.580 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.580 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.580 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.580 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.581 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 109.581 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 109.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.581 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 109.581 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 109.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 109.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.582 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.582 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.582 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.582 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.582 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.582 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.582 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.582 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.583 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 111.583 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 111.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.583 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 111.583 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 111.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 111.583 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.944 | state | lab state before the test, try 22: fail |
| 113.585 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.585 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.585 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.585 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.585 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.585 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 113.585 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 113.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.585 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 113.585 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 113.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 113.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.587 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.587 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.587 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.587 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.587 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.587 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 115.587 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 115.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.587 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 115.587 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 115.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 115.587 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.589 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.589 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.589 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.589 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.590 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.590 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.590 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.590 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 117.590 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 117.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.590 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 117.590 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 117.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 117.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.283 | state | lab state before the test, try 23: fail |
| 119.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.584 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.584 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.584 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.584 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.584 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.584 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.584 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.585 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x2 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version1Length: 0 |
| 119.585 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 119.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.585 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 119.585 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 119.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 119.585 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.000 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.033 | access-switch log | script,info networka access-uplink-member-loss end |
| 120.070 | switch1 log | script,info networka access-uplink-member-loss end |
| 120.100 | switch2 log | script,info networka access-uplink-member-loss end |
| 120.101 | switch log | marker 'networka access-uplink-member-loss end' written on access-switch, switch1, switch2 |
