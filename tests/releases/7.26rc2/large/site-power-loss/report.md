# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 3.432 to 3.63971 s | 4 s | 34 | pass |

## Traffic details

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 34 at one ping every 100 ms | 3.432 to 3.63971 s | pass |
| dc1 power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

## Intentional interruptions

These measured interruptions include deliberate host silence or power loss at a host. The combined interruption limits remain in force; they are not failover limits for a path that should stay available. Recovery is checked separately below.

| Step | Stream | Cause | Combined limit | Total lost pings | Longest measured interruption | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 21.944 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 21.94 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 345 at one ping every 100 ms | 35.7796 to 35.984 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 21.943 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 128 at one ping every 100 ms | 13.125 to 35.1691 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 136 at one ping every 100 ms | 13.9586 to 36.0027 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 345 at one ping every 100 ms | 35.7796 to 35.984 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 128 at one ping every 100 ms | 13.1254 to 35.1686 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.111 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +23.803 s.
- dc1-core2 showed a new boot at +24.016 s.
- dc1-dist1 showed a new boot at +15.295 s.
- dc1-dist2 showed a new boot at +15.521 s.
- dc1-firewall showed a new boot at +24.903 s.
- All lab checks passed at +35.606 s after power-on dispatch, against a 180 s recovery deadline.

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.472 | test | site-power-loss started in lab large-mlag |
| -2.709 | state | lab state before the test, try 1: pass |
| -2.676 | dc1-core1 log | script,info networka site-power-loss start |
| -2.642 | dc1-core2 log | script,info networka site-power-loss start |
| -2.613 | dc1-dist1 log | script,info networka site-power-loss start |
| -2.577 | dc1-dist2 log | script,info networka site-power-loss start |
| -2.541 | dc1-firewall log | script,info networka site-power-loss start |
| -2.501 | dc2-core1 log | script,info networka site-power-loss start |
| -2.453 | dc2-core2 log | script,info networka site-power-loss start |
| -2.426 | dc2-dist1 log | script,info networka site-power-loss start |
| -2.394 | dc2-dist2 log | script,info networka site-power-loss start |
| -2.353 | dc2-firewall log | script,info networka site-power-loss start |
| -2.350 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.126 | state | Every switch runs with spanning tree off. pass |
| -0.126 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.126 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.126 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.126 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.440 | quiet window | clean |
| 4.440 | step | Baseline |
| 8.440 | step | dc1 power lost |
| 8.846 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 8.866 | dc2-core1 log | interface,info dci link down |
| 8.936 | dc2-traffic-to-vrrp | 34 pings lost at one ping every 100 ms, traffic stopped for 3.432 to 3.64 s, reply absent at source |
| 8.941 | dc2-to-dc1-over-dci | 345 pings lost at one ping every 100 ms, traffic stopped for 35.78 to 35.984 s, request absent at destination |
| 8.949 | dc2-core2 log | interface,info dci link down |
| 9.243 | dc2-core1 log | interface,info ether4 link down |
| 9.487 | dc2-core2 log | interface,info ether4 link down |
| 9.788 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 12.424 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.827 | state | dc1 power lost pass |
| 29.827 | step | dc1 power restored |
| 29.899 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 30.729 | dc2-core2 log | interface,info dci link up |
| 30.746 | dc1-to-dc2-over-dci | 136 pings lost at one ping every 100 ms, traffic stopped for 13.959 to 36.003 s, reply absent at source, request absent at destination |
| 30.756 | dc2-core1 log | interface,info dci link up |
| 30.768 | dc1-traffic-to-dc1-service | 128 pings lost at one ping every 100 ms, traffic stopped for 13.125 to 35.169 s, request absent at destination |
| 30.776 | dc1-traffic-to-vrrp | 128 pings lost at one ping every 100 ms, traffic stopped for 13.125 to 35.169 s, reply absent at source |
| 31.252 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.478 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 31.514 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 45.411 | dc1-core1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe90:f400 via rest-api |
| 45.772 | dc1-dist1 log | system,error,critical router was rebooted without proper shutdown |
| 45.772 | dc1-dist1 log | interface,info lo link up |
| 45.772 | dc1-dist1 log | interface,info mgmt link up |
| 45.772 | dc1-dist1 log | interface,info core link up |
| 45.772 | dc1-dist1 log | interface,info traffic link up |
| 45.772 | dc1-dist1 log | interface,info service link up |
| 45.772 | dc1-dist1 log | interface,info core link down |
| 45.772 | dc1-dist1 log | interface,info core link up |
| 45.772 | dc1-dist1 log | interface,info traffic link down |
| 45.772 | dc1-dist1 log | interface,info traffic link up |
| 45.772 | dc1-dist1 log | interface,info service link down |
| 45.772 | dc1-dist1 log | interface,info service link up |
| 45.772 | dc1-dist1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe7d:9000 via rest-api |
| 55.442 | dc1-firewall log | system,error,critical router was rebooted without proper shutdown |
| 55.442 | dc1-firewall log | interface,info lo link up |
| 55.442 | dc1-firewall log | interface,info mgmt link up |
| 55.442 | dc1-firewall log | interface,info vlan390 link up |
| 55.442 | dc1-firewall log | interface,info cores link up |
| 55.442 | dc1-firewall log | script,error collector logging could not find the active management route |
| 58.348 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: fail |
| 62.337 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 62.340 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 65.505 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 81.505 | step | Power recovery |
| 84.505 | steps | last step ended |
| 87.263 | state | check after the steps: pass |
| 87.263 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 87.263 | state | Every switch runs with spanning tree off. pass |
| 87.263 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 87.263 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 87.263 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 87.263 | state | Both cables of every host are eligible in its LACP bond. pass |
| 87.264 | streams | measurement ended; captures wait for final replies |
| 87.777 | stopped | captures and streams stopped |
| 87.798 | dc1-core1 log | script,info networka site-power-loss end |
| 87.819 | dc1-core2 log | script,info networka site-power-loss end |
| 87.843 | dc1-dist1 log | script,info networka site-power-loss end |
| 87.874 | dc1-dist2 log | script,info networka site-power-loss end |
| 87.897 | dc1-firewall log | script,info networka site-power-loss end |
| 87.939 | dc2-core1 log | script,info networka site-power-loss end |
| 87.982 | dc2-core2 log | script,info networka site-power-loss end |
| 88.008 | dc2-dist1 log | script,info networka site-power-loss end |
| 88.046 | dc2-dist2 log | script,info networka site-power-loss end |
| 88.075 | dc2-firewall log | script,info networka site-power-loss end |
| 88.075 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
