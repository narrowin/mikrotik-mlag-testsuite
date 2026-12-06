# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 196 at one ping every 100 ms | 14.989 to 15.1939 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 195 at one ping every 100 ms | 14.999 to 15.2032 s | fail |
| Reboot recovery | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot recovery | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:eth1 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host1:eth1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 69 s. The switch reported 21 s at +31.5351 s.
- Full lab state was pass at +33.7962 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.921 | test | primary-reboot started in lab medium-b8-mstp-timer-pair |
| -2.466 | state | lab state before the test, try 1: pass |
| -2.422 | access-switch log | script,info networka primary-reboot start |
| -2.390 | switch1 log | script,info networka primary-reboot start |
| -2.342 | switch2 log | script,info networka primary-reboot start |
| -2.338 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -1.843 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| -1.842 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| -1.842 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| -0.115 | state | check before the steps: pass |
| -0.115 | state | All switches run 7.26beta8 and use lacp-strict=yes with min-links=1 on the RouterOS LACP bonds. pass |
| -0.115 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.115 | state | All three switches run MSTP. pass |
| -0.115 | state | The MLAG pair is the MSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| -0.115 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.115 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.115 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.061 | capture | started at host1:eth1 |
| -0.061 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 0.175 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 0.177 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 0.177 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 2.177 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 2.178 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 2.178 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 3.818 | quiet window | clean |
| 3.819 | step | Baseline |
| 4.188 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 4.188 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 4.189 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 6.189 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 6.191 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 6.192 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 7.821 | step | Reboot switch1 |
| 7.920 | reboot | dispatching the reboot to switch1 |
| 7.993 | reboot | switch1 command returned: accepted |
| 8.344 | host1-to-host2 | 44 pings lost at one ping every 100 ms, traffic stopped for 5.998 to 6.255 s, late reply, reply absent at source |
| 8.378 | host2-to-host1 | 43 pings lost at one ping every 100 ms, traffic stopped for 5.968 to 6.238 s, late reply, request absent at destination |
| 15.420 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.102 to 0.308 s, request absent at destination |
| 15.445 | host2-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.102 to 0.317 s, request absent at destination |
| 15.745 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 15.749 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 15.750 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 15.751 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 15.751 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 15.755 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 15.756 | switch2 log | bridge,stp access-switch:0  discarding |
| 15.757 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 15.829 | host1-to-host2 | 145 pings lost at one ping every 100 ms, traffic stopped for 14.989 to 15.194 s, request absent at destination |
| 15.852 | host2-to-host1 | 145 pings lost at one ping every 100 ms, traffic stopped for 14.999 to 15.203 s, request absent at destination |
| 16.785 | switch2 log | bridge,stp access-switch:0  learning |
| 17.754 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 17.757 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 17.757 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 17.757 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 17.758 | switch2 log | bridge,stp access-switch:0  discarding |
| 18.791 | switch2 log | bridge,stp access-switch:0  learning |
| 19.763 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 19.764 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 19.768 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 19.768 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 19.768 | switch2 log | bridge,stp access-switch:0  discarding |
| 20.297 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.803 | switch2 log | bridge,stp access-switch:0  learning |
| 21.764 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 21.768 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 21.768 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 21.768 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 21.768 | switch2 log | bridge,stp access-switch:0  discarding |
| 22.803 | switch2 log | bridge,stp access-switch:0  learning |
| 23.773 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 23.775 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 23.775 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 23.775 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 23.777 | switch2 log | bridge,stp access-switch:0  discarding |
| 24.808 | switch2 log | bridge,stp access-switch:0  learning |
| 25.306 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.773 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 25.777 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 25.777 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 25.777 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 25.778 | switch2 log | bridge,stp access-switch:0  discarding |
| 26.817 | switch2 log | bridge,stp access-switch:0  learning |
| 27.779 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 27.782 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 27.782 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 27.785 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 27.785 | switch2 log | bridge,stp access-switch:0  discarding |
| 28.813 | switch2 log | bridge,stp access-switch:0  learning |
| 29.813 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 29.813 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x7c { LEARN FWD AGREE DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 29.813 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorDesignated |
| 29.813 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_DISCARD |
| 29.813 | switch2 log | bridge,stp access-switch:0  discarding |
| 30.302 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 30.798 | switch2 log | bridge,warning "bridge" peer disconnected |
| 30.805 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 30.813 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 30.813 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 30.813 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 30.816 | access-switch log | bridge,stp uplink:0  becomes Root |
| 30.818 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 30.820 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 30.821 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 30.822 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.823 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 30.823 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 30.824 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 30.824 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210102 cistRemainingHops: 20 |
| 30.828 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210102 cistEpc: 0 cistRegionalRootId: 0x1000:020000210102 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210102 cistRemainingHops: 20 |
| 30.829 | switch2 log | bridge,warning "bridge" peer link down |
| 30.832 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 30.882 | switch2 log | bridge,stp access-switch:0  learning |
| 30.892 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 30.894 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 30.895 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 30.898 | switch2 log | bridge,stp access-switch:0  forwarding |
| 30.946 | switch2 log | bridge,stp ether2:0  learning |
| 30.947 | switch2 log | bridge,stp ether2:0  forwarding |
| 30.949 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.950 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 30.951 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 30.952 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 30.952 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 30.953 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 30.963 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 30.964 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 30.966 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_DISCARD |
| 30.967 | access-switch log | bridge,stp uplink:0  discarding |
| 31.023 | host1-to-host2 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.421 to 0.626 s, request absent at destination |
| 31.045 | access-switch log | interface,info uplink link down |
| 31.055 | host2-to-host1 | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.625 s, request absent at destination |
| 31.072 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.082 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.088 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 31.091 | access-switch log | bridge,stp,debug uplink:0  fdb flush |
| 31.093 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 31.114 | switch2 log | interface,info access-switch link down |
| 31.114 | switch2 log | interface,info host2 link down |
| 31.382 | access-switch log | interface,info uplink link up |
| 31.406 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 31.407 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 31.408 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 31.409 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210103 cistEpc: 0 cistRegionalRootId: 0x8000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 20 |
| 31.441 | switch2 log | interface,info host2 link up |
| 31.441 | switch2 log | interface,info access-switch link up |
| 31.462 | switch2 log | bridge,stp host2:0  becomes Designated |
| 31.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.463 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 31.467 | switch2 log | bridge,stp host2:0  learning |
| 31.468 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 31.471 | switch2 log | bridge,stp host2:0  forwarding |
| 31.499 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 31.501 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 31.502 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 31.503 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.506 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.507 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 31.507 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 31.507 | access-switch log | bridge,stp uplink:0  becomes Root |
| 31.508 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_PROPOSED |
| 31.511 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_SYNCED |
| 31.511 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_AGREED |
| 31.511 | access-switch log | bridge,stp,debug uplink:0  role transition REROOT |
| 31.511 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_LEARN |
| 31.511 | access-switch log | bridge,stp uplink:0  learning |
| 31.511 | access-switch log | bridge,stp,debug ether4:0  role transition DESIGNATED\_RETIRED |
| 31.511 | access-switch log | bridge,stp,debug uplink:0  role transition ROOT\_FORWARD |
| 31.513 | access-switch log | bridge,stp uplink:0  forwarding |
| 31.513 | access-switch log | bridge,stp,debug uplink:0  role transition REROOTED |
| 31.514 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 31.514 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 31.521 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 31.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 31.528 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 31.532 | switch2 log | bridge,stp access-switch:0  learning |
| 31.533 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 31.536 | switch2 log | bridge,stp access-switch:0  forwarding |
| 31.538 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 31.540 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 31.541 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.545 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 31.545 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.793 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 32.794 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 32.794 | switch2 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 32.794 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 32.847 | switch1 log | bridge,stp host2:0  becomes Designated |
| 32.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 32.860 | switch1 log | bridge,stp host2:0  learning |
| 32.860 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 32.860 | switch1 log | bridge,stp host2:0  forwarding |
| 32.887 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 22000 cistBridgeId: 0x8000:020000210103 cistRemainingHops: 19 |
| 32.889 | switch1 log | bridge,stp,debug access-switch:0  rcv info InferiorRootAlternate |
| 32.890 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_LEARN |
| 32.895 | switch1 log | bridge,stp access-switch:0  learning |
| 32.898 | switch1 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_FORWARD |
| 32.900 | switch1 log | bridge,stp access-switch:0  forwarding |
| 32.904 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 32.904 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 32.907 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 32.917 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 32.922 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 32.929 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 33.786 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 33.905 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 33.905 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 33.915 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 33.915 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 33.916 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3d { TC LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 33.916 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 34.916 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 35.926 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 35.926 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 35.926 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 37.922 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 37.923 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 37.923 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 39.925 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 39.926 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 39.926 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 41.716 | recovery | full lab state after reboot of switch1: pass |
| 41.935 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 41.936 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 41.936 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 43.929 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 43.931 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 43.931 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 45.936 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 45.939 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 45.939 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 47.930 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 47.933 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 47.934 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 49.931 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 49.936 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 49.936 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 51.933 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 51.935 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 51.935 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 53.930 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 53.932 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 53.933 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 55.944 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 55.946 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 55.947 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 57.719 | step | Reboot recovery |
| 57.940 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 57.941 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 57.941 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 59.944 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 59.945 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 59.945 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 60.723 | steps | last step ended |
| 61.955 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 61.962 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 61.962 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 63.973 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 63.978 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3c { LEARN FWD DSGN } cistRootId: 0x1000:020000210101 cistEpc: 0 cistRegionalRootId: 0x1000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210101 cistRemainingHops: 20 |
| 63.990 | access-switch log | bridge,stp,debug uplink:0  rcv info SuperiorDesignated |
| 64.850 | state | check after the steps: pass |
| 64.850 | state | All switches run 7.26beta8 and use lacp-strict=yes with min-links=1 on the RouterOS LACP bonds. pass |
| 64.850 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 64.850 | state | All three switches run MSTP. pass |
| 64.850 | state | The MLAG pair is the MSTP root bridge with switch1's bridge ID, and the access switch reaches it through its uplink. pass |
| 64.850 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 64.850 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 64.850 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 64.851 | streams | measurement ended; captures wait for final replies |
| 65.366 | stopped | captures and streams stopped |
| 65.410 | access-switch log | script,info networka primary-reboot end |
| 65.472 | switch1 log | script,info networka primary-reboot end |
| 65.554 | switch2 log | script,info networka primary-reboot end |
| 65.563 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
