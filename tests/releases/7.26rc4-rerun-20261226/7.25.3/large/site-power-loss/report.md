# PASS — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | 0 s | 0 s | 0 | pass |
| dc2-traffic-to-vrrp | 3.53995 to 3.74422 s | 4 s | 35 | pass |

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
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 35 at one ping every 100 ms | 3.53995 to 3.74422 s | pass |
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
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 21.736 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 21.7324 s | pass |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 337 at one ping every 100 ms | 34.9556 to 35.1591 s | pass |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 0 at one ping every 100 ms | 0 to 21.737 s | pass |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | 119 at one ping every 100 ms | 12.1884 to 34.0247 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | 129 at one ping every 100 ms | 13.231 to 35.0674 s | pass |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | 337 at one ping every 100 ms | 34.9556 to 35.1591 s | pass |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | 137 at one ping every 100 ms | 14.055 to 35.897 s | pass |

## State checks

**dc1 power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

**Power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service** · pass

- Every data cable of these nodes lost carrier for 20.107 s, and their RouterOS guests were paused.
- dc1-core1 showed a new boot at +20.786 s.
- dc1-core2 showed a new boot at +21.006 s.
- dc1-dist1 showed a new boot at +15.104 s.
- dc1-dist2 showed a new boot at +15.334 s.
- dc1-firewall showed a new boot at +15.564 s.
- All lab checks passed at +24.519 s after power-on dispatch, against a 180 s recovery deadline.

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

## Frame-rate check · dc1-core-peer-link-sync

**not captured** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · the test stops its switch, so it is not captured.
- dc1-core2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · dc1-dist-peer-link-sync

**not captured** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · the test stops its switch, so it is not captured.
- dc1-dist2:eth1 · the test stops its switch, so it is not captured.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 376 frames (188 from 52:54:00:59:f4:01, 188 from 52:54:00:9c:7e:01), most in 10 s: 66, from 37.2762 s (dc1 power restored), most in 1 s: 20 · pass.
- dc2-core2:eth1 · 376 frames (188 from 52:54:00:59:f4:01, 188 from 52:54:00:9c:7e:01), most in 10 s: 66, from 37.2762 s (dc1 power restored), most in 1 s: 20 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 356 frames (178 from 52:54:00:3c:c8:01, 178 from 52:54:00:d7:9d:01), most in 10 s: 56, from 24.0192 s (dc1 power lost), most in 1 s: 16 · pass.
- dc2-dist2:eth1 · 356 frames (178 from 52:54:00:3c:c8:01, 178 from 52:54:00:d7:9d:01), most in 10 s: 56, from 24.0192 s (dc1 power lost), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.714902 to 74.8055 s, dc1-core2 -0.670974 to 74.8476 s, dc1-dist1 -0.641381 to 74.8797 s, dc1-dist2 -0.606801 to 74.9212 s, dc1-firewall -0.566163 to 74.949 s, dc2-core1 -0.540471 to 74.9857 s, dc2-core2 -0.503051 to 75.0324 s, dc2-dist1 -0.46589 to 75.0724 s, dc2-dist2 -0.427228 to 75.1172 s, dc2-firewall -0.385218 to 75.1652 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.467 | test | site-power-loss started in lab large-mlag |
| -0.754 | state | lab state before the test, try 1: pass |
| -0.715 | dc1-core1 log | script,info networka site-power-loss start |
| -0.671 | dc1-core2 log | script,info networka site-power-loss start |
| -0.641 | dc1-dist1 log | script,info networka site-power-loss start |
| -0.607 | dc1-dist2 log | script,info networka site-power-loss start |
| -0.566 | dc1-firewall log | script,info networka site-power-loss start |
| -0.540 | dc2-core1 log | script,info networka site-power-loss start |
| -0.503 | dc2-core2 log | script,info networka site-power-loss start |
| -0.466 | dc2-dist1 log | script,info networka site-power-loss start |
| -0.427 | dc2-dist2 log | script,info networka site-power-loss start |
| -0.385 | dc2-firewall log | script,info networka site-power-loss start |
| -0.383 | switch log | marker 'networka site-power-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.129 | state | check before the steps: pass |
| -0.129 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.129 | state | Every switch runs with spanning tree off. pass |
| -0.129 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.129 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.129 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.129 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | capture | started at dc1-service:bond0 |
| -0.117 | capture | started at dc1-traffic:bond0 |
| -0.117 | capture | started at dc1-traffic:vlan390 |
| -0.066 | capture | started at dc2-core1:eth1 |
| -0.066 | capture | started at dc2-core2:eth1 |
| -0.066 | capture | started at dc2-dist1:eth1 |
| -0.066 | capture | started at dc2-dist2:eth1 |
| -0.066 | capture | started at dc2-service:bond0 |
| -0.066 | capture | started at dc2-traffic:bond0 |
| -0.066 | capture | started at dc2-traffic:vlan390 |
| -0.012 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.320 | quiet window | clean |
| 4.320 | step | Baseline |
| 8.320 | step | dc1 power lost |
| 8.844 | power | cutting power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 8.853 | dc2-core2 log | interface,info ether4 link down |
| 8.854 | dc2-to-dc1-over-dci | 337 pings lost at one ping every 100 ms, traffic stopped for 34.956 to 35.159 s, request absent at destination |
| 8.861 | dc2-traffic-to-vrrp | 35 pings lost at one ping every 100 ms, traffic stopped for 3.54 to 3.744 s, reply absent at source |
| 8.900 | dc2-core2 log | interface,info dci link down |
| 8.906 | dc2-core1 log | interface,info dci link down |
| 9.505 | dc2-core1 log | interface,info ether4 link down |
| 9.735 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) off and all data cables down |
| 12.404 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.782 | state | dc1 power lost pass |
| 29.782 | step | dc1 power restored |
| 29.842 | power | restoring power to dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) |
| 30.466 | dc2-core1 log | interface,info dci link up |
| 30.522 | dc2-core1 log | interface,info ether4 link up (speed 10G, full duplex) |
| 30.538 | dc1-traffic-to-vrrp | 137 pings lost at one ping every 100 ms, traffic stopped for 14.055 to 35.897 s, reply absent at source |
| 30.569 | dc1-traffic-to-dc1-service | 119 pings lost at one ping every 100 ms, traffic stopped for 12.188 to 34.025 s, request absent at destination |
| 30.569 | dc2-core2 log | interface,info dci link up |
| 30.570 | dc1-to-dc2-over-dci | 129 pings lost at one ping every 100 ms, traffic stopped for 13.231 to 35.067 s, request absent at destination |
| 30.868 | dc2-core2 log | interface,info ether4 link up (speed 10G, full duplex) |
| 31.208 | power | dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service (dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service) running and all data cables up |
| 45.303 | dc1-core1 log | system,error,critical login failure for user admin from fe80::5054:1ff:fedd:4a00 via rest-api |
| 45.369 | dc1-core2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fec7:f500 via rest-api |
| 45.705 | dc1-dist2 log | system,error,critical login failure for user admin from fe80::5054:1ff:fe94:ed00 via rest-api |
| 51.727 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 51.731 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 54.361 | recovery | full lab state after the power loss of dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc1-traffic, dc1-service: pass |
| 70.361 | step | Power recovery |
| 73.362 | steps | last step ended |
| 74.266 | state | check after the steps: pass |
| 74.266 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 74.266 | state | Every switch runs with spanning tree off. pass |
| 74.266 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 74.266 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 74.266 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 74.266 | state | Both cables of every host are eligible in its LACP bond. pass |
| 74.266 | streams | measurement ended; captures wait for final replies |
| 74.778 | stopped | captures and streams stopped |
| 74.805 | dc1-core1 log | script,info networka site-power-loss end |
| 74.848 | dc1-core2 log | script,info networka site-power-loss end |
| 74.880 | dc1-dist1 log | script,info networka site-power-loss end |
| 74.921 | dc1-dist2 log | script,info networka site-power-loss end |
| 74.949 | dc1-firewall log | script,info networka site-power-loss end |
| 74.986 | dc2-core1 log | script,info networka site-power-loss end |
| 75.032 | dc2-core2 log | script,info networka site-power-loss end |
| 75.072 | dc2-dist1 log | script,info networka site-power-loss end |
| 75.117 | dc2-dist2 log | script,info networka site-power-loss end |
| 75.165 | dc2-firewall log | script,info networka site-power-loss end |
| 75.168 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
