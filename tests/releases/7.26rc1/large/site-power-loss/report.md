# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 2.70602 to 2.91088 s | 4 s | 27 | pass |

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
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 27 at one ping every 100 ms | 2.70602 to 2.91088 s | pass |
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
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 131 at one ping every 100 ms | 35.3855 to 35.5897 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 130 at one ping every 100 ms | 35.2899 to 35.4909 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 341 at one ping every 100 ms | 35.384 to 35.5884 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 136 at one ping every 100 ms | 35.8993 to 36.1039 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 131 at one ping every 100 ms | 35.3855 to 35.5897 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 130 at one ping every 100 ms | 35.2899 to 35.4909 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 341 at one ping every 100 ms | 35.384 to 35.5884 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 136 at one ping every 100 ms | 35.8993 to 36.1039 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.092 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +20.941 s.
- dc1-core2 showed a new boot at +21.162 s.
- dc1-dist1 showed a new boot at +15.270 s.
- dc1-dist2 showed a new boot at +15.498 s.
- dc1-firewall showed a new boot at +15.726 s.
- All lab checks passed at +24.734 s after power-on dispatch, against a 180 s recovery deadline.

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
| -3.535 | test | site-power-loss started in lab large-mlag |
| -2.786 | state | lab state before the test, try 1: pass |
| -2.748 | dc1-core1 log | script,info networka site-power-loss start |
| -2.710 | dc1-core2 log | script,info networka site-power-loss start |
| -2.669 | dc1-dist1 log | script,info networka site-power-loss start |
| -2.634 | dc1-dist2 log | script,info networka site-power-loss start |
| -2.586 | dc1-firewall log | script,info networka site-power-loss start |
| -2.550 | dc2-core1 log | script,info networka site-power-loss start |
| -2.509 | dc2-core2 log | script,info networka site-power-loss start |
| -2.465 | dc2-dist1 log | script,info networka site-power-loss start |
| -2.426 | dc2-dist2 log | script,info networka site-power-loss start |
| -2.382 | dc2-firewall log | script,info networka site-power-loss start |
| -2.378 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.128 | state | check before the steps: pass |
| -0.128 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.128 | state | Every switch runs with spanning tree off. pass |
| -0.128 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.128 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.128 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.128 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.070 | capture | started at dc1-service:bond0 |
| -0.070 | capture | started at dc1-traffic:bond0 |
| -0.070 | capture | started at dc1-traffic:vlan390 |
| -0.070 | capture | started at dc2-service:bond0 |
| -0.070 | capture | started at dc2-traffic:bond0 |
| -0.070 | capture | started at dc2-traffic:vlan390 |
| -0.015 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.012 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.444 | quiet window | clean |
| 4.445 | step | Baseline |
| 8.445 | step | dc1 power lost |
| 8.858 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 8.896 | dc2-to-dc1-over-dci | 341 pings lost at one ping every 100 ms, traffic stopped for 35.384 to 35.588 s, request absent at destination |
| 8.928 | dc1-traffic-to-dc1-service | 131 pings lost at one ping every 100 ms, traffic stopped for 35.386 to 35.59 s, request absent at destination |
| 8.931 | dc1-to-dc2-over-dci | 130 pings lost at one ping every 100 ms, traffic stopped for 35.29 to 35.491 s, request absent at destination |
| 8.933 | dc1-traffic-to-vrrp | 136 pings lost at one ping every 100 ms, traffic stopped for 35.899 to 36.104 s, reply absent at source |
| 8.934 | dc2-core1 log | interface,info dci link down |
| 8.942 | dc2-traffic-to-vrrp | 27 pings lost at one ping every 100 ms, traffic stopped for 2.706 to 2.911 s, reply absent at source |
| 8.951 | dc2-core2 log | interface,info dci link down |
| 9.132 | dc2-core2 log | interface,info ether4 link down |
| 9.821 | dc2-core1 log | interface,info ether4 link down |
| 9.905 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 11.680 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.930 | state | dc1 power lost pass |
| 29.930 | step | dc1 power restored |
| 29.997 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 30.841 | dc2-core2 log | interface,info dci link up |
| 30.933 | dc2-core1 log | interface,info dci link up |
| 31.157 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.620 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 31.828 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 45.098 | dc1-dist1 log | system,error,critical router was rebooted without proper shutdown |
| 45.098 | dc1-dist1 log | interface,info lo link up |
| 45.098 | dc1-dist1 log | interface,info mgmt link up |
| 45.098 | dc1-dist1 log | interface,info core link up |
| 45.098 | dc1-dist1 log | interface,info traffic link up |
| 45.098 | dc1-dist1 log | interface,info service link up |
| 45.098 | dc1-dist1 log | interface,info core link down |
| 45.098 | dc1-dist1 log | interface,info core link up |
| 45.098 | dc1-dist1 log | interface,info traffic link down |
| 45.098 | dc1-dist1 log | interface,info traffic link up |
| 45.098 | dc1-dist1 log | interface,info service link down |
| 45.098 | dc1-dist1 log | interface,info service link up |
| 45.098 | dc1-dist1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fea1:1a00 via rest-api |
| 45.467 | dc1-firewall log | system,error,critical router was rebooted without proper shutdown |
| 45.468 | dc1-firewall log | interface,info lo link up |
| 45.468 | dc1-firewall log | interface,info mgmt link up |
| 45.468 | dc1-firewall log | interface,info vlan390 link up |
| 45.468 | dc1-firewall log | interface,info cores link up |
| 45.468 | dc1-firewall log | vrrp,info vrrp390 now BACKUP |
| 45.468 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe0e:3b00 via rest-api |
| 45.488 | dc1-core1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fed9:e100 via rest-api |
| 45.662 | dc1-core2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fed4:6900 via rest-api |
| 46.093 | dc1-dist2 log | system,error,critical router was rebooted without proper shutdown |
| 46.093 | dc1-dist2 log | interface,info lo link up |
| 46.093 | dc1-dist2 log | interface,info mgmt link up |
| 46.093 | dc1-dist2 log | interface,info core link up |
| 46.093 | dc1-dist2 log | interface,info traffic link up |
| 46.093 | dc1-dist2 log | interface,info service link up |
| 46.093 | dc1-dist2 log | interface,info core link down |
| 46.093 | dc1-dist2 log | interface,info core link up |
| 46.093 | dc1-dist2 log | interface,info traffic link down |
| 46.093 | dc1-dist2 log | interface,info traffic link up |
| 46.093 | dc1-dist2 log | interface,info service link down |
| 46.093 | dc1-dist2 log | interface,info service link up |
| 46.093 | dc1-dist2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe20:ac00 via rest-api |
| 52.429 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 52.434 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 54.731 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 70.731 | step | Power recovery |
| 73.731 | steps | last step ended |
| 76.496 | state | check after the steps: pass |
| 76.496 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 76.496 | state | Every switch runs with spanning tree off. pass |
| 76.496 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 76.496 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 76.496 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 76.496 | state | Both cables of every host are eligible in its LACP bond. pass |
| 76.496 | streams | measurement ended; captures wait for final replies |
| 77.008 | stopped | captures and streams stopped |
| 77.029 | dc1-core1 log | script,info networka site-power-loss end |
| 77.052 | dc1-core2 log | script,info networka site-power-loss end |
| 77.074 | dc1-dist1 log | script,info networka site-power-loss end |
| 77.098 | dc1-dist2 log | script,info networka site-power-loss end |
| 77.131 | dc1-firewall log | script,info networka site-power-loss end |
| 77.172 | dc2-core1 log | script,info networka site-power-loss end |
| 77.194 | dc2-core2 log | script,info networka site-power-loss end |
| 77.217 | dc2-dist1 log | script,info networka site-power-loss end |
| 77.246 | dc2-dist2 log | script,info networka site-power-loss end |
| 77.278 | dc2-firewall log | script,info networka site-power-loss end |
| 77.283 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
