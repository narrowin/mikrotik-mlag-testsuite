# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 3.12112 to 3.32599 s | 4 s | 31 | pass |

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
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 31 at one ping every 100 ms | 3.12112 to 3.32599 s | pass |
| dc1 power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 10 at one ping every 100 ms | 0.936008 to 1.14501 s | pass |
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
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 22.2644 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 22.2498 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 483 at one ping every 100 ms | 50.1253 to 50.3296 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 22.2561 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 212 at one ping every 100 ms | 15.6157 to 37.984 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 270 at one ping every 100 ms | 27.9775 to 50.3295 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 483 at one ping every 100 ms | 50.1253 to 50.3296 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 255 at one ping every 100 ms | 23.8169 to 46.176 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.140 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +29.185 s.
- dc1-core2 showed a new boot at +29.413 s.
- dc1-dist1 showed a new boot at +29.653 s.
- dc1-dist2 showed a new boot at +29.884 s.
- dc1-firewall showed a new boot at +23.951 s.
- All lab checks passed at +33.513 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.498 | test | site-power-loss started in lab large-mlag |
| -2.659 | state | lab state before the test, try 1: pass |
| -2.624 | dc1-core1 log | script,info networka site-power-loss start |
| -2.592 | dc1-core2 log | script,info networka site-power-loss start |
| -2.561 | dc1-dist1 log | script,info networka site-power-loss start |
| -2.522 | dc1-dist2 log | script,info networka site-power-loss start |
| -2.482 | dc1-firewall log | script,info networka site-power-loss start |
| -2.439 | dc2-core1 log | script,info networka site-power-loss start |
| -2.414 | dc2-core2 log | script,info networka site-power-loss start |
| -2.372 | dc2-dist1 log | script,info networka site-power-loss start |
| -2.337 | dc2-dist2 log | script,info networka site-power-loss start |
| -2.304 | dc2-firewall log | script,info networka site-power-loss start |
| -2.303 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.132 | state | Every switch runs with spanning tree off. pass |
| -0.132 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.132 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.132 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.132 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.074 | capture | started at dc1-service:bond0 |
| -0.073 | capture | started at dc1-traffic:bond0 |
| -0.073 | capture | started at dc1-traffic:vlan390 |
| -0.073 | capture | started at dc2-service:bond0 |
| -0.073 | capture | started at dc2-traffic:bond0 |
| -0.073 | capture | started at dc2-traffic:vlan390 |
| -0.018 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.014 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.009 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.556 | quiet window | clean |
| 4.556 | step | Baseline |
| 8.556 | step | dc1 power lost |
| 9.002 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 9.039 | dc2-traffic-to-vrrp | 31 pings lost at one ping every 100 ms, traffic stopped for 3.121 to 3.326 s, reply absent at source |
| 9.051 | dc2-to-dc1-over-dci | 483 pings lost at one ping every 100 ms, traffic stopped for 50.125 to 50.33 s, request absent at destination |
| 9.058 | dc2-core1 log | interface,info dci link down |
| 9.074 | dc2-core2 log | interface,info dci link down |
| 9.412 | dc2-core1 log | interface,info ether4 link down |
| 9.482 | dc2-core2 log | interface,info ether4 link down |
| 10.066 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 12.242 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 30.105 | state | dc1 power lost pass |
| 30.105 | step | dc1 power restored |
| 30.205 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 31.168 | dc2-core1 log | interface,info dci link up |
| 31.186 | dc2-core2 log | interface,info dci link up |
| 31.194 | dc1-traffic-to-dc1-service | 151 pings lost at one ping every 100 ms, traffic stopped for 15.616 to 37.984 s, request absent at destination |
| 31.201 | dc1-to-dc2-over-dci | 270 pings lost at one ping every 100 ms, traffic stopped for 27.978 to 50.329 s, reply absent at source, request absent at destination |
| 31.256 | dc1-traffic-to-vrrp | 230 pings lost at one ping every 100 ms, traffic stopped for 23.817 to 46.176 s, reply absent at source |
| 31.445 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.514 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.977 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 48.160 | dc1-traffic-to-dc1-service | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination |
| 54.643 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe3d:9b00 via rest-api |
| 55.047 | dc1-core1 log | interface,info dist link down |
| 55.048 | dc1-core1 log | interface,info dist link up |
| 55.055 | dc1-core1 log | interface,info firewall link down |
| 55.055 | dc1-core1 log | interface,info firewall link up |
| 55.061 | dc1-core1 log | interface,info dci link down |
| 55.065 | dc1-core1 log | interface,info dci link up |
| 56.646 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 56.650 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 56.664 | dc2-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.145 s, reply absent at source |
| 56.681 | dc1-traffic-to-vrrp | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.699 s, late reply, reply absent at source |
| 56.743 | dc1-dist2 log | interface,info core link down |
| 56.746 | dc1-dist2 log | interface,info core link up |
| 56.754 | dc1-dist2 log | interface,info traffic link down |
| 56.755 | dc1-dist2 log | interface,info traffic link up |
| 56.763 | dc1-dist2 log | interface,info service link down |
| 56.763 | dc1-dist2 log | interface,info service link up |
| 59.862 | dc1-dist1 log | system,error,critical router was rebooted without proper shutdown |
| 59.862 | dc1-dist1 log | interface,info lo link up |
| 59.862 | dc1-dist1 log | interface,info mgmt link up |
| 59.862 | dc1-dist1 log | interface,info traffic link up |
| 59.862 | dc1-dist1 log | interface,info core link up |
| 59.862 | dc1-dist1 log | interface,info service link up |
| 59.862 | dc1-dist1 log | interface,info core link down |
| 59.862 | dc1-dist1 log | interface,info core link up |
| 59.862 | dc1-dist1 log | interface,info traffic link down |
| 59.862 | dc1-dist1 log | interface,info traffic link up |
| 59.862 | dc1-dist1 log | interface,info service link down |
| 59.862 | dc1-dist1 log | interface,info service link up |
| 59.862 | dc1-dist1 log | script,error collector logging could not find the active management route |
| 63.719 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 79.719 | step | Power recovery |
| 82.719 | steps | last step ended |
| 85.471 | state | check after the steps: pass |
| 85.471 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 85.471 | state | Every switch runs with spanning tree off. pass |
| 85.471 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 85.471 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 85.471 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 85.471 | state | Both cables of every host are eligible in its LACP bond. pass |
| 85.471 | streams | measurement ended; captures wait for final replies |
| 85.987 | stopped | captures and streams stopped |
| 86.026 | dc1-core1 log | script,info networka site-power-loss end |
| 86.062 | dc1-core2 log | script,info networka site-power-loss end |
| 86.105 | dc1-dist1 log | script,info networka site-power-loss end |
| 86.129 | dc1-dist2 log | script,info networka site-power-loss end |
| 86.158 | dc1-firewall log | script,info networka site-power-loss end |
| 86.184 | dc2-core1 log | script,info networka site-power-loss end |
| 86.207 | dc2-core2 log | script,info networka site-power-loss end |
| 86.249 | dc2-dist1 log | script,info networka site-power-loss end |
| 86.273 | dc2-dist2 log | script,info networka site-power-loss end |
| 86.297 | dc2-firewall log | script,info networka site-power-loss end |
| 86.298 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
