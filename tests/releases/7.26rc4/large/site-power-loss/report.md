# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 3.01595 to 3.2233 s | 4 s | 30 | pass |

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
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 30 at one ping every 100 ms | 3.01595 to 3.2233 s | pass |
| dc1 power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 1 at one ping every 100 ms | 0 to 0.208024 s | pass |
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
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 122 at one ping every 100 ms | 34.4367 to 34.641 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 139 at one ping every 100 ms | 36.1759 to 36.384 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 348 at one ping every 100 ms | 36.1405 to 36.344 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 139 at one ping every 100 ms | 36.1918 to 36.4 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 122 at one ping every 100 ms | 34.4367 to 34.641 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 139 at one ping every 100 ms | 36.1759 to 36.384 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 348 at one ping every 100 ms | 36.1405 to 36.344 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 139 at one ping every 100 ms | 36.1918 to 36.4 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.112 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +20.904 s.
- dc1-core2 showed a new boot at +21.121 s.
- dc1-dist1 showed a new boot at +15.237 s.
- dc1-dist2 showed a new boot at +15.462 s.
- dc1-firewall showed a new boot at +15.690 s.
- All lab checks passed at +31.969 s after power-on dispatch, against a 180 s recovery deadline.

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
| -1.502 | test | site-power-loss started in lab large-mlag |
| -0.748 | state | lab state before the test, try 1: pass |
| -0.707 | dc1-core1 log | script,info networka site-power-loss start |
| -0.668 | dc1-core2 log | script,info networka site-power-loss start |
| -0.620 | dc1-dist1 log | script,info networka site-power-loss start |
| -0.591 | dc1-dist2 log | script,info networka site-power-loss start |
| -0.560 | dc1-firewall log | script,info networka site-power-loss start |
| -0.522 | dc2-core1 log | script,info networka site-power-loss start |
| -0.500 | dc2-core2 log | script,info networka site-power-loss start |
| -0.460 | dc2-dist1 log | script,info networka site-power-loss start |
| -0.435 | dc2-dist2 log | script,info networka site-power-loss start |
| -0.402 | dc2-firewall log | script,info networka site-power-loss start |
| -0.400 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.125 | state | Every switch runs with spanning tree off. pass |
| -0.125 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.125 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.125 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.125 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.068 | capture | started at dc1-service:bond0 |
| -0.068 | capture | started at dc1-traffic:bond0 |
| -0.068 | capture | started at dc1-traffic:vlan390 |
| -0.068 | capture | started at dc2-service:bond0 |
| -0.068 | capture | started at dc2-traffic:bond0 |
| -0.068 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.010 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.384 | quiet window | clean |
| 4.384 | step | Baseline |
| 8.384 | step | dc1 power lost |
| 8.924 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 8.931 | dc1-traffic-to-dc1-service | 122 pings lost at one ping every 100 ms, traffic stopped for 34.437 to 34.641 s, request absent at destination |
| 8.939 | dc2-traffic-to-vrrp | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.223 s, reply absent at source |
| 8.939 | dc1-traffic-to-vrrp | 139 pings lost at one ping every 100 ms, traffic stopped for 36.192 to 36.4 s, reply absent at source |
| 8.955 | dc1-to-dc2-over-dci | 139 pings lost at one ping every 100 ms, traffic stopped for 36.176 to 36.384 s, request absent at destination |
| 8.976 | dc2-to-dc1-over-dci | 348 pings lost at one ping every 100 ms, traffic stopped for 36.14 to 36.344 s, request absent at destination |
| 9.009 | dc2-core2 log | interface,info dci link down |
| 9.025 | dc2-core1 log | interface,info dci link down |
| 9.440 | dc2-core1 log | interface,info ether4 link down |
| 9.800 | dc2-core2 log | interface,info ether4 link down |
| 9.881 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 11.956 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.926 | state | dc1 power lost pass |
| 29.926 | step | dc1 power restored |
| 29.993 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 30.789 | dc2-core2 log | interface,info dci link up |
| 30.804 | dc2-core1 log | interface,info dci link up |
| 30.823 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.454 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.497 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 45.434 | dc1-core1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe65:2c00 via rest-api |
| 45.653 | dc1-core2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fec3:2100 via rest-api |
| 45.870 | dc1-dist2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe53:8400 via rest-api |
| 52.756 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 52.760 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 52.779 | dc2-traffic-to-vrrp | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 54.647 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: error |
| 61.962 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 77.962 | step | Power recovery |
| 80.963 | steps | last step ended |
| 81.864 | state | check after the steps: pass |
| 81.864 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 81.864 | state | Every switch runs with spanning tree off. pass |
| 81.864 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 81.864 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 81.864 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 81.864 | state | Both cables of every host are eligible in its LACP bond. pass |
| 81.864 | streams | measurement ended; captures wait for final replies |
| 82.377 | stopped | captures and streams stopped |
| 82.401 | dc1-core1 log | script,info networka site-power-loss end |
| 82.435 | dc1-core2 log | script,info networka site-power-loss end |
| 82.465 | dc1-dist1 log | script,info networka site-power-loss end |
| 82.495 | dc1-dist2 log | script,info networka site-power-loss end |
| 82.524 | dc1-firewall log | script,info networka site-power-loss end |
| 82.559 | dc2-core1 log | script,info networka site-power-loss end |
| 82.602 | dc2-core2 log | script,info networka site-power-loss end |
| 82.636 | dc2-dist1 log | script,info networka site-power-loss end |
| 82.662 | dc2-dist2 log | script,info networka site-power-loss end |
| 82.689 | dc2-firewall log | script,info networka site-power-loss end |
| 82.692 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
