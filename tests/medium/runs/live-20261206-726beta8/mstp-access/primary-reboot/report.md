# ERROR — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- The state before the test was not checked.
- The switch log syslog/switches.log was not saved, so the log rules are not judged.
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
| -28.929 | switch1 log | interface,info ether4 link down |
| -26.414 | switch1 log | ssh,critical SSH host key regenerated: SHA256:O5vGohanghHz08/V3RFnLuC69Utfsln4iNaCApJ7bEg= |
| -25.552 | switch1 log | bridge,stp ether2:0  learning |
| -25.549 | switch1 log | bridge,stp ether2:0  forwarding |
| -25.245 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -24.919 | switch1 log | interface,info ether3 link up (speed 10G, full duplex) |
| -24.919 | switch1 log | interface,info ether4 link up (speed 10G, full duplex) |
| -24.771 | switch2 log | interface,info ether3 link up (speed 10G, full duplex) |
| -24.766 | switch2 log | interface,info ether4 link up (speed 10G, full duplex) |
| -23.463 | access-switch log | ssh,critical SSH host key regenerated: SHA256:3j5ktIwMbWaGnaCv3MOjZxTEnSMGVobxZatD2Loy5LQ= |
| -23.058 | access-switch log | interface,info uplink link up |
| -23.043 | switch1 log | interface,info access-switch link up |
| -23.040 | access-switch log | bridge,stp uplink:0  becomes Designated |
| -23.040 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| -23.037 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| -23.036 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -23.029 | switch1 log | bridge,stp access-switch:0  becomes Designated |
| -23.028 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -23.027 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -23.027 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| -23.026 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 20 |
| -23.021 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 20 |
| -23.021 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| -22.990 | switch2 log | interface,info access-switch link up |
| -22.948 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| -22.947 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| -22.947 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| -22.743 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -22.709 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -22.229 | switch2 log | ssh,critical SSH host key regenerated: SHA256:kJ7SnBDs+YCLA9Ong/i77mjcAfqIgtG/ja/P110hb7Q= |
| -21.859 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -21.856 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -21.856 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.856 | switch2 log | bridge,stp access-switch:0  becomes Root |
| -21.856 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.856 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.856 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -21.856 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -21.855 | switch2 log | bridge,stp access-switch:0  learning |
| -21.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.853 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -21.853 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -21.852 | switch2 log | bridge,stp access-switch:0  forwarding |
| -21.852 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -21.852 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.852 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -21.851 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| -21.838 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| -21.835 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -21.834 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -21.833 | switch1 log | bridge,stp access-switch:0  becomes Root |
| -21.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -21.832 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.831 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOT |
| -21.831 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| -21.829 | switch1 log | bridge,stp access-switch:0  learning |
| -21.829 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.828 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| -21.828 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| -21.827 | switch1 log | bridge,stp access-switch:0  forwarding |
| -21.826 | switch1 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| -21.826 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -21.825 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| -21.823 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| -21.823 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -21.814 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| -21.814 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| -21.814 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| -21.814 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| -21.807 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| -21.743 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| -21.741 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| -21.741 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -19.857 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -19.855 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -19.851 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.851 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.851 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.850 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -19.850 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -19.850 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.848 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -19.848 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -19.736 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| -19.736 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -19.736 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| -19.735 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| -19.735 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| -19.706 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| -19.705 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| -17.847 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -17.845 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -17.844 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.842 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.841 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.841 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.839 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -17.838 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -17.837 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.837 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -17.835 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.361 | switch2 log | interface,info host2 link up |
| -17.328 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.325 | switch2 log | bridge,stp host2:0  becomes Designated |
| -17.323 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.320 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.320 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -17.314 | switch2 log | bridge,stp host2:0  learning |
| -17.311 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.310 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -17.307 | switch2 log | bridge,stp host2:0  forwarding |
| -17.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.297 | switch1 log | interface,info host2 link up |
| -17.233 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.230 | switch1 log | bridge,stp host2:0  becomes Designated |
| -17.228 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.225 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -17.224 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| -17.221 | switch1 log | bridge,stp host2:0  learning |
| -17.219 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -17.217 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| -17.215 | switch1 log | bridge,stp host2:0  forwarding |
| -17.215 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.840 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -15.838 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -15.838 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.838 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.838 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.838 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.838 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.835 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -15.833 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -15.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -15.833 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -15.833 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -15.833 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.835 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -13.830 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -13.830 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.830 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.829 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.829 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.828 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.828 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -13.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -13.825 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -13.824 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -13.823 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -13.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.830 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -11.827 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -11.827 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.827 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.827 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.827 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.827 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.825 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -11.825 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -11.823 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -11.821 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -11.821 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -11.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.825 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -9.824 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -9.823 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.823 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.822 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.822 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.822 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.820 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -9.820 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -9.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -9.820 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -9.820 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -9.820 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.820 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -7.817 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -7.817 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.817 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.817 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.817 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.817 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.816 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -7.815 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -7.815 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -7.815 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -7.814 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -7.814 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.812 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -5.810 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -5.810 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.806 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.806 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.806 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.805 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.805 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -5.805 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -5.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -5.805 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -5.805 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -5.805 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.806 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -3.804 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -3.804 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.804 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.804 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.803 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.803 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.802 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -3.802 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -3.802 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -3.802 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -3.802 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -3.801 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.801 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -1.799 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -1.799 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.798 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.795 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.795 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.795 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.795 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -1.795 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -1.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -1.795 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -1.795 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -1.795 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.000 | test | primary-reboot started in lab medium-b8-mstp-access |
| 0.204 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 0.206 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 0.206 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.206 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.206 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.206 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.208 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 0.209 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 0.209 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 0.209 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 0.209 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 0.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.206 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 2.210 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 2.210 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.210 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.210 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.210 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.210 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.210 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 2.210 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 2.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 2.210 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 2.210 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 2.210 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.208 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 4.208 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.208 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.208 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.208 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.209 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 4.210 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 4.210 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 4.211 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.211 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 4.211 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.211 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 4.266 | state | lab state before the test, try 1: fail |
| 6.213 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 6.216 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 6.216 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.216 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.217 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.217 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.217 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.217 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 6.218 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 6.218 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 6.218 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 6.218 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 6.218 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.217 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 8.219 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 8.219 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.219 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.219 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.219 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.219 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.222 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 8.222 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 8.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 8.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 8.223 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 8.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.220 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 10.223 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 10.223 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.223 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.223 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.223 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.223 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 10.224 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 10.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 10.224 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 10.224 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.224 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.415 | state | lab state before the test, try 2: fail |
| 12.245 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 12.255 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 12.260 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.260 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.261 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.261 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.261 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.268 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 12.270 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 12.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 12.272 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 12.272 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 12.272 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.244 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 14.247 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 14.247 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.247 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.247 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.247 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.247 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.248 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 14.248 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 14.248 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 14.248 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 14.248 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 14.248 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.247 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 16.250 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 16.250 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.250 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.250 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.250 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.250 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.253 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 16.253 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 16.253 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 16.253 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 16.253 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 16.253 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.253 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 18.257 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 18.267 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.267 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.267 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.267 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.267 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.270 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 18.276 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 18.279 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 18.280 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 18.284 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 18.285 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.266 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 20.281 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 20.282 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.283 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.283 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.290 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 20.290 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.291 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.295 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 20.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 20.295 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 20.295 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 20.295 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.283 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 22.294 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 22.298 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.298 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.298 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.298 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.304 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 22.305 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 22.307 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 22.308 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 22.309 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 22.309 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.298 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 24.302 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 24.302 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 24.302 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.302 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.302 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.302 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.303 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 24.303 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.303 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 24.304 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 24.304 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 24.864 | state | lab state before the test, try 3: fail |
| 26.302 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 26.305 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 26.305 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.305 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.305 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.305 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.305 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.306 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 26.307 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 26.307 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 26.307 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 26.307 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 26.307 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.309 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 28.310 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 28.311 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.312 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.312 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.312 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.312 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.314 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 28.314 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 28.314 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 28.314 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 28.314 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 28.314 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.430 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 30.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 30.472 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.472 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.478 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.490 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 30.544 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 30.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.571 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 30.571 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.571 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.428 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 32.436 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 32.436 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.436 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.436 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.436 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.450 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 32.450 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.450 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.450 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.465 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 33.526 | state | lab state before the test, try 4: fail |
| 34.435 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 34.437 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 34.437 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.437 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.437 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.437 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 34.437 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.438 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.438 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.438 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.438 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.439 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 36.441 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 36.442 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.442 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.442 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.442 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.443 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 36.444 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.444 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.444 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.444 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.445 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 38.456 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 38.458 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.459 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.459 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.459 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.464 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 38.473 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.474 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.477 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.481 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.462 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 40.482 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 40.482 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.483 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.483 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.483 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.527 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 40.528 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.539 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.540 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.543 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.886 | state | lab state before the test, try 5: fail |
| 42.481 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 42.486 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 42.486 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.486 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.486 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.486 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.486 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 42.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.503 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 44.506 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 44.506 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.506 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.506 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.506 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.511 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.512 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 44.512 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.512 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.513 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.513 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 46.530 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 46.531 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.536 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.536 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.536 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.549 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 46.553 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.555 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.559 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.561 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.533 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 48.538 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 48.546 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.548 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 48.550 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.551 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.553 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.555 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.557 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.562 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.563 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.563 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.945 | state | lab state before the test, try 6: fail |
| 50.529 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 50.529 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 50.530 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.530 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.531 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.532 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.532 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.534 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 50.534 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.534 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.535 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.536 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.536 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.536 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 52.538 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 52.538 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.538 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.538 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.538 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.541 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 52.541 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.541 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.541 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.542 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.542 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.543 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 54.543 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 54.547 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.547 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.548 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.550 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 54.551 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.552 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.552 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.552 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.552 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.553 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.553 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 56.556 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 56.556 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.556 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.556 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.556 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.556 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.557 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 56.557 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.557 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.557 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.557 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.557 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 57.257 | state | lab state before the test, try 7: fail |
| 58.549 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 58.550 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 58.551 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.551 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.552 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.552 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.552 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.553 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 58.554 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.554 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.554 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.554 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.554 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 60.554 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 60.556 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.556 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.556 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.556 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.556 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.557 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 60.558 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.559 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.559 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.560 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.560 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.560 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 62.566 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 62.568 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.568 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.568 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.568 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.568 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.575 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 62.576 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.576 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.576 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.576 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.564 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 64.565 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 64.565 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.565 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.565 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.565 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.568 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 64.568 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.568 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.568 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.568 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.826 | state | lab state before the test, try 8: fail |
| 66.568 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 66.570 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 66.571 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.571 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.571 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.571 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.573 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 66.574 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.574 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.574 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.574 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.574 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 68.577 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 68.577 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.577 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.577 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.577 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.577 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.581 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 68.581 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.581 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.581 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.581 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.584 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 70.586 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 70.586 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.586 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.586 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.586 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.586 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.588 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 70.589 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.589 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.589 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.590 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.590 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.029 | state | lab state before the test, try 9: fail |
| 72.580 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 72.583 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 72.585 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.585 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.585 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.586 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.587 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.587 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 72.591 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.591 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.591 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.591 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.591 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.583 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 74.593 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 74.593 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.593 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.593 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.593 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.593 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.597 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 74.597 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.597 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.597 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.597 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.597 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.589 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 76.595 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 76.595 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.595 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.595 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.595 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.595 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.596 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 76.596 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.596 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.596 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.596 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.594 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 78.597 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 78.600 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.600 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.601 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.601 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.601 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.602 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 78.604 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.606 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.606 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.606 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 79.326 | state | lab state before the test, try 10: fail |
| 80.608 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 80.609 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 80.609 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.610 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.611 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.611 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.611 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.615 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 80.615 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 80.615 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 80.615 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 80.615 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 80.616 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.614 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 82.623 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 82.629 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.629 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.629 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.629 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.629 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.642 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 82.645 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 82.645 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 82.645 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 82.645 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 82.645 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.625 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 84.626 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 84.627 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.627 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.627 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.627 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.629 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 84.629 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 84.629 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 84.629 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 84.629 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 84.629 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.334 | state | lab state before the test, try 11: fail |
| 86.629 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 86.632 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 86.632 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.632 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.632 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.632 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.635 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 86.635 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 86.635 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 86.635 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 86.635 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 86.635 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.634 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 88.635 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 88.635 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.635 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.636 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.636 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.636 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.638 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 88.639 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 88.640 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 88.640 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 88.640 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 88.640 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.642 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 90.643 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 90.643 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.643 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.647 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.647 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.648 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.649 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 90.649 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 90.649 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 90.649 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 90.652 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 90.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.643 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 92.645 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 92.645 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.645 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.645 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.645 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.645 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.647 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 92.647 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 92.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 92.647 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 92.647 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 92.647 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 93.658 | state | lab state before the test, try 12: fail |
| 94.649 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 94.653 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 94.653 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 94.653 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.653 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.653 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.653 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.654 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 94.654 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 94.654 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 94.654 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 94.654 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.654 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 96.656 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 96.656 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.656 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.656 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.656 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.656 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 96.658 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 96.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 96.658 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 96.658 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 96.658 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.661 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 98.664 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 98.664 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.667 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.668 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.668 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.669 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.672 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 98.672 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 98.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 98.673 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 98.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 98.675 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.668 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 100.670 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 100.671 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.671 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.671 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.671 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.673 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 100.673 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 100.673 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.674 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 100.674 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 100.674 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 100.822 | state | lab state before the test, try 13: fail |
| 102.673 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 102.674 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 102.674 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.674 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.674 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.674 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.676 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 102.676 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 102.676 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 102.677 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 102.677 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 102.678 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.676 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 104.677 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 104.678 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.678 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.678 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.678 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.680 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 104.680 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 104.681 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 104.681 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 104.681 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 104.681 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.683 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 106.686 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 106.686 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.686 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.686 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.686 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.688 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 106.688 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 106.688 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 106.688 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 106.688 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 106.688 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 107.893 | state | lab state before the test, try 14: fail |
| 108.691 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 108.693 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 108.694 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.694 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.694 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.694 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.694 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.695 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 108.695 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 108.695 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 108.696 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 108.697 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 108.698 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.698 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 110.699 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 110.700 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.700 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.700 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.700 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.700 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 110.702 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 110.702 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 110.702 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 110.702 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 110.703 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.706 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 112.711 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 112.711 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.711 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.712 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.712 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.712 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.717 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 112.720 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 112.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 112.721 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 112.721 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 112.721 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.708 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 114.715 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 114.719 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.726 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.726 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 114.726 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 114.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.726 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.727 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 114.727 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 114.727 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 114.727 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.719 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 116.720 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 116.721 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.721 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.721 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.721 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.722 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.724 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 116.725 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 116.726 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.727 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 116.727 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 116.728 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 116.936 | state | lab state before the test, try 15: fail |
| 118.720 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 118.724 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 118.730 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.730 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.734 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 118.737 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 118.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 118.737 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 118.737 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 118.737 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 120.003 | stopped | captures and streams stopped |
| 120.004 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.036 | access-switch log | script,info networka primary-reboot end |
| 120.075 | switch1 log | script,info networka primary-reboot end |
| 120.112 | switch2 log | script,info networka primary-reboot end |
| 120.118 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
