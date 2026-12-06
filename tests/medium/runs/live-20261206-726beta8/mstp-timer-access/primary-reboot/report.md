# FAIL — primary-reboot

Reboot switch1 in its checked MLAG primary role and measure both directions between host1 and host2.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | host1:eth1 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | host2:bond0 → host1:eth1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host1:eth1 → host2:bond0 | 5 s | 236 at one ping every 100 ms | 21.4651 to 21.6691 s | fail |
| Reboot switch1 | host2:bond0 → host1:eth1 | 5 s | 236 at one ping every 100 ms | 21.5233 to 21.7258 s | fail |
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

- Uptime before dispatch was 83 s. The switch reported 22 s at +31 s.
- Full lab state was pass at +48.6945 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -9.118 | test | primary-reboot started in lab medium-b8-mstp-timer-access |
| -2.464 | state | lab state before the test, try 1: pass |
| -2.434 | access-switch log | script,info networka primary-reboot start |
| -2.394 | switch1 log | script,info networka primary-reboot start |
| -2.339 | switch2 log | script,info networka primary-reboot start |
| -2.333 | switch log | marker 'networka primary-reboot start' written on access-switch, switch1, switch2 |
| -0.733 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -0.731 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -0.731 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.730 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.730 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| -0.730 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.730 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.729 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| -0.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.729 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| -0.729 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| -0.729 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | All switches run 7.26beta8 and use lacp-strict=yes with min-links=1 on the RouterOS LACP bonds. pass |
| -0.117 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.117 | state | All three switches run MSTP. pass |
| -0.117 | state | The access switch is the MSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| -0.117 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| -0.117 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| -0.117 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| -0.064 | capture | started at host1:eth1 |
| -0.063 | capture | started at host2:bond0 |
| -0.005 | host1-to-host2 | started from host1:eth1 to host2:bond0 at 10.110.0.12 |
| -0.002 | host2-to-host1 | started from host2:bond0 to host1:eth1 at 10.110.0.11 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 1.270 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 1.274 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 1.274 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.274 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.274 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.274 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.277 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 1.277 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 1.278 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 1.281 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 1.283 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 1.283 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.287 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 3.292 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 3.293 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.293 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.294 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.299 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.300 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.301 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 3.301 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 3.303 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.304 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 3.304 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 3.304 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 3.995 | quiet window | clean |
| 3.996 | step | Baseline |
| 5.285 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 5.288 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 5.290 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.296 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.296 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.296 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.297 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.299 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 5.302 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 5.302 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 5.302 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 5.302 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 5.303 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.292 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 7.314 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 7.314 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.314 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.317 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.318 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.318 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.327 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 7.327 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 7.327 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.330 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 7.331 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 7.332 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 7.997 | step | Reboot switch1 |
| 8.141 | reboot | dispatching the reboot to switch1 |
| 8.205 | reboot | switch1 command returned: accepted |
| 8.894 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.92 to 3.126 s, reply absent at source |
| 8.922 | host2-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.813 to 3.02 s, request absent at destination |
| 9.299 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 9.299 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 9.299 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 9.299 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 9.310 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 9.311 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 9.311 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.320 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 11.328 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 11.333 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 11.333 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 11.333 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 11.333 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 11.333 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.330 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 13.336 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 13.339 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 13.340 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 13.341 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 13.343 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 13.343 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.348 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 15.358 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 15.358 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 15.367 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 15.368 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 15.369 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 15.373 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.354 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 17.365 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 17.368 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 17.376 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 17.376 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 17.376 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 17.379 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.367 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 19.367 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 19.367 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 19.367 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 19.367 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 19.367 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.367 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.372 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 21.372 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 21.372 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 21.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 21.372 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 21.372 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.372 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.383 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 23.386 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 23.386 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 23.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 23.386 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 23.386 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 23.386 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.054 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 25.380 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 25.381 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 25.383 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 25.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 25.383 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 25.383 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 25.383 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.389 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 27.393 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 27.393 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 27.393 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 27.393 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 27.393 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 27.393 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.394 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 29.397 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 29.397 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 29.397 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 29.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 29.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 29.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.053 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 30.734 | switch2 log | bridge,warning "bridge" peer disconnected |
| 30.739 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.740 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 2000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 30.745 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 2000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 30.748 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 30.749 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.750 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.753 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.753 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 30.754 | switch2 log | bridge,warning "bridge" peer link down |
| 30.759 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_AGREED |
| 30.760 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 2000 cistBridgeId: 0x8000:020000210102 cistRemainingHops: 19 |
| 30.770 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x78 { LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8002 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 2000 cistBridgeId: 0x8000:020000210102 cistRemainingHops: 19 |
| 30.773 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 30.816 | switch2 log | bridge,stp ether2:0  learning |
| 30.821 | switch2 log | bridge,stp ether2:0  forwarding |
| 30.823 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.824 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 30.827 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 30.828 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 30.833 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 2000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 30.836 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x79 { TC LEARN FWD AGREE ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x87d2 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 2000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 30.836 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 30.894 | host1-to-host2 | 207 pings lost at one ping every 100 ms, traffic stopped for 21.465 to 21.669 s, request absent at destination |
| 30.901 | host2-to-host1 | 208 pings lost at one ping every 100 ms, traffic stopped for 21.523 to 21.726 s, request absent at destination |
| 30.904 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 30.906 | access-switch log | interface,info uplink link down |
| 30.993 | switch2 log | interface,info host2 link down |
| 31.101 | switch2 log | interface,info access-switch link down |
| 31.135 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 31.228 | access-switch log | interface,info uplink link up |
| 31.274 | access-switch log | bridge,stp uplink:0  becomes Designated |
| 31.278 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_PROPOSE |
| 31.280 | access-switch log | bridge,stp,debug uplink:0  role transition DESIGNATED\_SYNCED |
| 31.284 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 31.337 | switch2 log | interface,info host2 link up |
| 31.377 | switch2 log | bridge,stp host2:0  becomes Designated |
| 31.379 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 31.380 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 31.385 | switch2 log | bridge,stp host2:0  learning |
| 31.385 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 31.390 | switch2 log | bridge,stp host2:0  forwarding |
| 31.440 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 20 |
| 31.440 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 31.442 | switch2 log | interface,info access-switch link up |
| 31.482 | switch2 log | bridge,stp access-switch:0  becomes Designated |
| 31.484 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_PROPOSE |
| 31.484 | switch2 log | bridge,stp,debug access-switch:0  role transition DESIGNATED\_SYNCED |
| 31.490 | switch2 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 20 |
| 31.492 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x8000:020000210101 cistEpc: 0 cistRegionalRootId: 0x8000:020000210101 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 20 |
| 31.492 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorDesignated |
| 32.395 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 32.399 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 32.399 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 32.399 | switch2 log | bridge,stp access-switch:0  becomes Root |
| 32.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 32.399 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 32.399 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.399 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOT |
| 32.399 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_LEARN |
| 32.400 | switch2 log | bridge,stp access-switch:0  learning |
| 32.401 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_RETIRED |
| 32.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_RETIRED |
| 32.403 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_FORWARD |
| 32.406 | switch2 log | bridge,stp access-switch:0  forwarding |
| 32.406 | switch2 log | bridge,stp,debug access-switch:0  role transition REROOTED |
| 32.406 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 32.406 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 32.406 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 32.456 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 32.456 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 32.475 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 33.297 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 33.299 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 33.299 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 33.299 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 33.820 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 34.393 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 34.395 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 34.395 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.395 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.395 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.395 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.395 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.397 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 34.398 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 34.399 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 34.399 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.400 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 34.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.401 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 34.825 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 35.297 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 35.297 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 35.299 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 35.299 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 36.402 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 36.403 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 36.403 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.403 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.403 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.403 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.406 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 36.407 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 36.408 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 36.408 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.409 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 36.409 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 36.409 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.408 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 38.409 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 38.411 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.411 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 38.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.411 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.411 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.411 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.415 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 38.416 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 38.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.417 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 38.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 38.417 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.414 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 40.416 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 40.419 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.419 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.419 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.419 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.421 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 40.422 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 40.423 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 40.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.424 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 40.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 40.424 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 41.542 | recovery | full lab state after reboot of switch1: fail |
| 42.423 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 42.425 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 42.425 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.425 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.425 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.425 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.430 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 42.430 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 42.430 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 42.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.430 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 42.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 42.430 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.431 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 44.432 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 44.432 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.432 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.432 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.432 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.435 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 44.437 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 44.437 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 44.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.437 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 44.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 44.437 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.437 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 46.445 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 46.446 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.446 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.446 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.446 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.447 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 46.447 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 46.447 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 46.448 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.448 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 46.449 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 46.449 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.447 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 48.455 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 48.455 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.455 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.455 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.455 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.459 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0xe { PROP DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 48.460 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 48.462 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 48.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 48.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 48.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 49.127 | recovery | full lab state after reboot of switch1: fail |
| 50.453 | access-switch log | bridge,stp uplink:0  learning |
| 50.457 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 50.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 50.458 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.458 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.458 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.458 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.462 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x1e { PROP LEARN DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 50.462 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 50.462 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 50.462 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.462 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 50.464 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 50.465 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.454 | access-switch log | bridge,stp uplink:0  forwarding |
| 52.458 | access-switch log | bridge,stp,debug uplink:0  TCHANGE start |
| 52.458 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3f { TC PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 52.458 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3f { TC PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 52.459 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.460 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.460 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.460 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.460 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 52.460 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 52.461 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3f { TC PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 52.462 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 52.463 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 52.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.463 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 52.463 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.468 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 52.468 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 52.468 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 52.468 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 52.468 | switch1 log | bridge,stp,debug access-switch:0  fdb flush |
| 52.471 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE start |
| 52.471 | switch2 log | bridge,stp,debug access-switch:0  fdb flush |
| 53.349 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 53.352 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x39 { TC LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 53.352 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 54.461 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3f { TC PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 54.467 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3f { TC PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 54.469 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.470 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.470 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.470 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.471 | switch2 log | bridge,stp,debug ether2:0  fdb flush |
| 54.477 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3f { TC PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 54.481 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 54.481 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 54.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.481 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 54.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.481 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 54.481 | switch1 log | bridge,stp,debug ether2:0  fdb flush |
| 54.874 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 54.875 | switch2 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 55.361 | switch1 log | bridge,stp,debug access-switch:0  TCHANGE over |
| 55.364 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 55.365 | switch1 log | bridge,stp,debug access-switch tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 55.368 | access-switch log | bridge,stp,debug uplink rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x38 { LEARN FWD ROOT } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8003 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 20000 cistBridgeId: 0x8000:020000210101 cistRemainingHops: 19 |
| 55.370 | access-switch log | bridge,stp,debug uplink:0  rcv info InferiorRootAlternate |
| 55.461 | access-switch log | bridge,stp,debug uplink:0  TCHANGE over |
| 56.472 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 56.474 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 56.474 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.474 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.474 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.474 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.474 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.475 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 56.478 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 56.478 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 56.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.478 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 56.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.478 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 56.836 | recovery | full lab state after reboot of switch1: pass |
| 58.479 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 58.480 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 58.481 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.481 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.482 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.482 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.482 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 58.485 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 58.485 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 58.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.485 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 58.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 58.485 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.482 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 60.483 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 60.483 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.484 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.484 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.484 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.485 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 60.487 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 60.487 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 60.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.487 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 60.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 60.487 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.487 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 62.490 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 62.490 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.490 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.490 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.490 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.490 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.493 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 62.494 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 62.494 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 62.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.496 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 62.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 62.496 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.491 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 64.493 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 64.493 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.493 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.493 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.494 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.494 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.495 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 64.496 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 64.497 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 64.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.497 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 64.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 64.497 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.497 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 66.498 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 66.500 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.500 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.500 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.500 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.500 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 66.500 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 66.501 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 66.501 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.502 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 66.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 66.503 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.500 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 68.500 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 68.501 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.502 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.503 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.503 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.503 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.505 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 68.505 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 68.505 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 68.507 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.509 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 68.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 68.510 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.506 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 70.507 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 70.508 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.508 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.508 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.508 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.508 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 70.509 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 70.510 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 70.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.512 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 70.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 70.512 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.512 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 72.514 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 72.514 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.514 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.514 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.514 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.516 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 72.517 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 72.519 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 72.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.519 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 72.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.519 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 72.838 | step | Reboot recovery |
| 74.517 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 74.520 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 74.520 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.520 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.520 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.520 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.521 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 74.522 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 74.523 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 74.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.523 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 74.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 74.523 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 75.842 | steps | last step ended |
| 76.520 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 76.523 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 76.525 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.525 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.526 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.526 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.526 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.528 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 76.528 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 76.528 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 76.528 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.528 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 76.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 76.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.524 | access-switch log | bridge,stp,debug uplink tx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 78.527 | switch2 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 78.529 | switch2 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.529 | switch2 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.529 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.529 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.529 | switch1 log | bridge,stp,debug access-switch rx bpdu protoId: 0x0 protoVer: 0x3 type: 0x2 flags: 0x3e { PROP LEARN FWD DSGN } cistRootId: 0x1000:020000210103 cistEpc: 0 cistRegionalRootId: 0x1000:020000210103 portId: 0x8001 messageAge: 0(0) maxAge: 5120(20) helloTime: 512(2) forwardDelay: 3840(15) version3Length: 64 mstConfigId: {selector: 0, name: medium-beta8, revision: 0, digest: 0xac36177f50283cd4b83821d8ab26de62} cistIpc: 0 cistBridgeId: 0x1000:020000210103 cistRemainingHops: 20 |
| 78.529 | switch1 log | bridge,stp,debug access-switch:0  rcv info SuperiorDesignated |
| 78.529 | switch1 log | bridge,stp,debug access-switch:0  role transition ROOT\_PROPOSED |
| 78.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.529 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 78.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.529 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_DISCARD |
| 78.919 | state | check after the steps: pass |
| 78.919 | state | All switches run 7.26beta8 and use lacp-strict=yes with min-links=1 on the RouterOS LACP bonds. pass |
| 78.919 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| 78.919 | state | All three switches run MSTP. pass |
| 78.919 | state | The access switch is the MSTP root bridge, and both MLAG peers reach it through their MLAG bond to it. pass |
| 78.919 | state | Every bridge port of the three switches forwards, and the host ports are edge ports. pass |
| 78.919 | state | Both bond members of the access switch uplink are synchronized, collecting and distributing. pass |
| 78.919 | state | Both bond members of host2 have carrier and are eligible in its LACP bond. pass |
| 78.919 | streams | measurement ended; captures wait for final replies |
| 79.427 | stopped | captures and streams stopped |
| 79.464 | access-switch log | script,info networka primary-reboot end |
| 79.498 | switch1 log | script,info networka primary-reboot end |
| 79.531 | switch2 log | script,info networka primary-reboot end |
| 79.534 | switch log | marker 'networka primary-reboot end' written on access-switch, switch1, switch2 |
