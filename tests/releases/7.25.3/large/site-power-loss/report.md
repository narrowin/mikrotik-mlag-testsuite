# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 3.32799 to 3.53476 s | 4 s | 33 | pass |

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
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 33 at one ping every 100 ms | 3.32799 to 3.53476 s | pass |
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
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 123 at one ping every 100 ms | 34.4229 to 34.632 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 228 at one ping every 100 ms | 45.3364 to 45.5408 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 436 at one ping every 100 ms | 45.2409 to 45.4456 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 123 at one ping every 100 ms | 34.4189 to 34.6232 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 187 at one ping every 100 ms | 34.4229 to 34.632 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 228 at one ping every 100 ms | 45.3364 to 45.5408 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 436 at one ping every 100 ms | 45.2409 to 45.4456 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 216 at one ping every 100 ms | 34.4189 to 34.6232 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.095 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +23.310 s.
- dc1-core2 showed a new boot at +23.529 s.
- dc1-dist1 showed a new boot at +23.759 s.
- dc1-dist2 showed a new boot at +17.872 s.
- dc1-firewall showed a new boot at +18.090 s.
- All lab checks passed at +34.407 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.513 | test | site-power-loss started in lab large-mlag |
| -2.725 | state | lab state before the test, try 1: pass |
| -2.694 | dc1-core1 log | script,info networka site-power-loss start |
| -2.664 | dc1-core2 log | script,info networka site-power-loss start |
| -2.622 | dc1-dist1 log | script,info networka site-power-loss start |
| -2.587 | dc1-dist2 log | script,info networka site-power-loss start |
| -2.544 | dc1-firewall log | script,info networka site-power-loss start |
| -2.514 | dc2-core1 log | script,info networka site-power-loss start |
| -2.476 | dc2-core2 log | script,info networka site-power-loss start |
| -2.429 | dc2-dist1 log | script,info networka site-power-loss start |
| -2.397 | dc2-dist2 log | script,info networka site-power-loss start |
| -2.353 | dc2-firewall log | script,info networka site-power-loss start |
| -2.348 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.128 | state | Every switch runs with spanning tree off. pass |
| -0.128 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.128 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.128 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.012 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.351 | quiet window | clean |
| 4.351 | step | Baseline |
| 8.352 | step | dc1 power lost |
| 8.765 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 8.783 | dc2-traffic-to-vrrp | 33 pings lost at one ping every 100 ms, traffic stopped for 3.328 to 3.535 s, reply absent at source |
| 8.804 | dc1-traffic-to-vrrp | 123 pings lost at one ping every 100 ms, traffic stopped for 34.419 to 34.623 s, reply absent at source |
| 8.819 | dc2-core2 log | interface,info dci link down |
| 8.824 | dc1-traffic-to-dc1-service | 123 pings lost at one ping every 100 ms, traffic stopped for 34.423 to 34.632 s, request absent at destination |
| 8.831 | dc1-to-dc2-over-dci | 228 pings lost at one ping every 100 ms, traffic stopped for 45.336 to 45.541 s, reply absent at source, request absent at destination |
| 8.843 | dc2-core1 log | interface,info ether4 link down |
| 8.858 | dc2-core1 log | interface,info dci link down |
| 8.862 | dc2-to-dc1-over-dci | 436 pings lost at one ping every 100 ms, traffic stopped for 45.241 to 45.446 s, request absent at destination |
| 9.060 | dc2-core2 log | interface,info ether4 link down |
| 9.756 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 12.199 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.780 | state | dc1 power lost pass |
| 29.780 | step | dc1 power restored |
| 29.851 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 30.599 | dc2-core2 log | interface,info dci link up |
| 30.638 | dc2-core1 log | interface,info dci link up |
| 30.843 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.058 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.347 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 44.343 | dc1-traffic-to-vrrp | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.656 s, reply absent at source |
| 44.599 | dc1-traffic-to-dc1-service | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.447 s, request absent at destination |
| 44.866 | dc1-core2 log | interface,info dist link down |
| 44.866 | dc1-core2 log | interface,info dist link up |
| 44.866 | dc1-core2 log | interface,info firewall link down |
| 44.866 | dc1-core2 log | interface,info firewall link up |
| 44.866 | dc1-core2 log | interface,info dci link down |
| 44.866 | dc1-core2 log | interface,info dci link up |
| 44.866 | dc1-core2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe06:2700 via rest-api |
| 45.750 | dc1-dist2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe98:a000 via rest-api |
| 47.961 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 51.185 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 51.185 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 51.196 | dc1-traffic-to-vrrp | 30 pings lost at one ping every 100 ms, traffic stopped for 3.019 to 3.224 s, reply absent at source |
| 51.613 | dc1-dist2 log | interface,info core link down |
| 51.616 | dc1-dist2 log | interface,info core link up |
| 51.622 | dc1-dist2 log | interface,info traffic link down |
| 51.623 | dc1-dist2 log | interface,info traffic link up |
| 51.630 | dc1-dist2 log | interface,info service link down |
| 51.631 | dc1-dist2 log | interface,info service link up |
| 51.879 | dc1-traffic-to-dc1-service | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.416 s, request absent at destination |
| 53.498 | dc1-dist1 log | system,error,critical router was rebooted without proper shutdown |
| 53.498 | dc1-dist1 log | interface,info lo link up |
| 53.498 | dc1-dist1 log | interface,info mgmt link up |
| 53.498 | dc1-dist1 log | interface,info core link up |
| 53.498 | dc1-dist1 log | interface,info traffic link up |
| 53.498 | dc1-dist1 log | interface,info service link up |
| 53.498 | dc1-dist1 log | script,error collector logging could not find the active management route |
| 53.498 | dc1-dist1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe59:b900 via rest-api |
| 57.136 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: fail |
| 64.258 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 80.259 | step | Power recovery |
| 83.259 | steps | last step ended |
| 86.013 | state | check after the steps: pass |
| 86.013 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 86.013 | state | Every switch runs with spanning tree off. pass |
| 86.013 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 86.013 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 86.013 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 86.013 | state | Both cables of every host are eligible in its LACP bond. pass |
| 86.013 | streams | measurement ended; captures wait for final replies |
| 86.523 | stopped | captures and streams stopped |
| 86.557 | dc1-core1 log | script,info networka site-power-loss end |
| 86.589 | dc1-core2 log | script,info networka site-power-loss end |
| 86.625 | dc1-dist1 log | script,info networka site-power-loss end |
| 86.663 | dc1-dist2 log | script,info networka site-power-loss end |
| 86.691 | dc1-firewall log | script,info networka site-power-loss end |
| 86.712 | dc2-core1 log | script,info networka site-power-loss end |
| 86.734 | dc2-core2 log | script,info networka site-power-loss end |
| 86.757 | dc2-dist1 log | script,info networka site-power-loss end |
| 86.779 | dc2-dist2 log | script,info networka site-power-loss end |
| 86.812 | dc2-firewall log | script,info networka site-power-loss end |
| 86.814 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
