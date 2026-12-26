# PASS — firewall-loss

Power off the dc1 firewall, withdraw its data links, and bring it back with a fresh boot. The dc2 firewall must take over the VRRP address, and dc1 must take it back after power returns. The streams between hosts cross no firewall and must continue; the pings to the VRRP address may stop only while the address moves.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 26 at one ping every 100 ms | 2.60218 to 2.80703 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 26 at one ping every 100 ms | 2.60227 to 2.80702 s | pass |
| dc1-firewall power restored | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**dc1-firewall power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

**Power loss of dc1-firewall** · pass

- Data cables lost carrier and the guest was paused for 20.106 s.
- The new boot was detected at +24.217 s, with all lab checks passing at +35.665 s after power-on dispatch, against a 180 s recovery deadline.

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

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 392 frames (196 from 52:54:00:39:71:01, 196 from 52:54:00:53:c3:01), most in 10 s: 60, from 1.5092 s (quiet window), most in 1 s: 12 · pass.
- dc1-core2:eth1 · 392 frames (196 from 52:54:00:39:71:01, 196 from 52:54:00:53:c3:01), most in 10 s: 60, from 1.50921 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 388 frames (194 from 52:54:00:68:37:01, 194 from 52:54:00:d1:f2:01), most in 10 s: 54, from 47.4355 s (dc1-firewall power restored), most in 1 s: 10 · pass.
- dc1-dist2:eth1 · 388 frames (194 from 52:54:00:68:37:01, 194 from 52:54:00:d1:f2:01), most in 10 s: 54, from 47.4355 s (dc1-firewall power restored), most in 1 s: 10 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 392 frames (196 from 52:54:00:4c:a6:01, 196 from 52:54:00:f1:2c:01), most in 10 s: 52, from 33.0868 s (dc1-firewall power restored), most in 1 s: 8 · pass.
- dc2-core2:eth1 · 392 frames (196 from 52:54:00:4c:a6:01, 196 from 52:54:00:f1:2c:01), most in 10 s: 52, from 33.0868 s (dc1-firewall power restored), most in 1 s: 8 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 422 frames (211 from 52:54:00:15:4d:01, 211 from 52:54:00:99:ba:01), most in 10 s: 66, from 46.7202 s (dc1-firewall power restored), most in 1 s: 22 · pass.
- dc2-dist2:eth1 · 422 frames (211 from 52:54:00:15:4d:01, 211 from 52:54:00:99:ba:01), most in 10 s: 66, from 46.7202 s (dc1-firewall power restored), most in 1 s: 22 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.750445 to 85.3074 s, dc1-core2 -0.715415 to 85.3488 s, dc1-dist1 -0.689295 to 85.39 s, dc1-dist2 -0.647761 to 85.4181 s, dc1-firewall -0.612276 to 85.4484 s, dc2-core1 -0.573836 to 85.4864 s, dc2-core2 -0.533972 to 85.5305 s, dc2-dist1 -0.49007 to 85.5749 s, dc2-dist2 -0.453452 to 85.619 s, dc2-firewall -0.423951 to 85.6496 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.551 | test | firewall-loss started in lab large-mlag |
| -0.791 | state | lab state before the test, try 1: pass |
| -0.750 | dc1-core1 log | script,info networka firewall-loss start |
| -0.715 | dc1-core2 log | script,info networka firewall-loss start |
| -0.689 | dc1-dist1 log | script,info networka firewall-loss start |
| -0.648 | dc1-dist2 log | script,info networka firewall-loss start |
| -0.612 | dc1-firewall log | script,info networka firewall-loss start |
| -0.574 | dc2-core1 log | script,info networka firewall-loss start |
| -0.534 | dc2-core2 log | script,info networka firewall-loss start |
| -0.490 | dc2-dist1 log | script,info networka firewall-loss start |
| -0.453 | dc2-dist2 log | script,info networka firewall-loss start |
| -0.424 | dc2-firewall log | script,info networka firewall-loss start |
| -0.418 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.139 | state | check before the steps: pass |
| -0.139 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.139 | state | Every switch runs with spanning tree off. pass |
| -0.139 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.139 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.139 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.139 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.121 | capture | started at dc1-core1:eth1 |
| -0.121 | capture | started at dc1-core2:eth1 |
| -0.121 | capture | started at dc1-dist1:eth1 |
| -0.119 | capture | started at dc1-dist2:eth1 |
| -0.119 | capture | started at dc1-service:bond0 |
| -0.119 | capture | started at dc1-traffic:bond0 |
| -0.119 | capture | started at dc1-traffic:vlan390 |
| -0.119 | capture | started at dc2-core1:eth1 |
| -0.069 | capture | started at dc2-core2:eth1 |
| -0.069 | capture | started at dc2-dist1:eth1 |
| -0.069 | capture | started at dc2-dist2:eth1 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.010 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.384 | quiet window | clean |
| 4.384 | step | Baseline |
| 8.384 | step | dc1-firewall power lost |
| 8.692 | power | cutting power to dc1-firewall |
| 8.702 | dc1-core1 log | interface,info firewall link down |
| 8.703 | dc1-core2 log | interface,info firewall link down |
| 8.717 | dc2-traffic-to-vrrp | 26 pings lost at one ping every 100 ms, traffic stopped for 2.602 to 2.807 s, reply absent at source |
| 8.725 | dc1-traffic-to-vrrp | 26 pings lost at one ping every 100 ms, traffic stopped for 2.602 to 2.807 s, reply absent at source |
| 8.982 | dc1-core2 log | interface,info ether5 link down |
| 9.108 | power | dc1-firewall off and all data cables down |
| 9.673 | dc1-core1 log | interface,info ether5 link down |
| 11.355 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.154 | state | dc1-firewall power lost pass |
| 29.154 | step | dc1-firewall power restored |
| 29.214 | power | restoring power to dc1-firewall |
| 29.492 | dc1-core1 log | interface,info firewall link up |
| 29.494 | dc1-core2 log | interface,info firewall link up |
| 29.682 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 29.998 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.102 | power | dc1-firewall running and all data cables up |
| 53.134 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe60:f700 via rest-api |
| 55.934 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 55.939 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 57.527 | recovery | full lab state after the power loss of dc1-firewall: error |
| 64.879 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 80.879 | step | Power recovery |
| 83.880 | steps | last step ended |
| 84.766 | state | check after the steps: pass |
| 84.766 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 84.766 | state | Every switch runs with spanning tree off. pass |
| 84.766 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 84.766 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 84.766 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 84.766 | state | Both cables of every host are eligible in its LACP bond. pass |
| 84.766 | streams | measurement ended; captures wait for final replies |
| 85.277 | stopped | captures and streams stopped |
| 85.307 | dc1-core1 log | script,info networka firewall-loss end |
| 85.349 | dc1-core2 log | script,info networka firewall-loss end |
| 85.390 | dc1-dist1 log | script,info networka firewall-loss end |
| 85.418 | dc1-dist2 log | script,info networka firewall-loss end |
| 85.448 | dc1-firewall log | script,info networka firewall-loss end |
| 85.486 | dc2-core1 log | script,info networka firewall-loss end |
| 85.530 | dc2-core2 log | script,info networka firewall-loss end |
| 85.575 | dc2-dist1 log | script,info networka firewall-loss end |
| 85.619 | dc2-dist2 log | script,info networka firewall-loss end |
| 85.650 | dc2-firewall log | script,info networka firewall-loss end |
| 85.656 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
