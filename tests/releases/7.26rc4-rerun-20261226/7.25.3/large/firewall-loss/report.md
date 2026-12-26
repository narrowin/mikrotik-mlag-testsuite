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
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 34 at one ping every 100 ms | 3.43576 to 3.64001 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 34 at one ping every 100 ms | 3.43206 to 3.63676 s | pass |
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

- Data cables lost carrier and the guest was paused for 20.128 s.
- The new boot was detected at +10.879 s, with all lab checks passing at +22.342 s after power-on dispatch, against a 180 s recovery deadline.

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
- dc1-core1:eth1 · 344 frames (172 from 52:54:00:c7:f5:01, 172 from 52:54:00:dd:4a:01), most in 10 s: 58, from 58.0668 s (dc1-firewall power restored), most in 1 s: 16 · pass.
- dc1-core2:eth1 · 344 frames (172 from 52:54:00:c7:f5:01, 172 from 52:54:00:dd:4a:01), most in 10 s: 58, from 58.0668 s (dc1-firewall power restored), most in 1 s: 16 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 326 frames (163 from 52:54:00:94:ed:01, 163 from 52:54:00:fa:74:01), most in 10 s: 50, from 61.5455 s (dc1-firewall power restored), most in 1 s: 12 · pass.
- dc1-dist2:eth1 · 326 frames (163 from 52:54:00:94:ed:01, 163 from 52:54:00:fa:74:01), most in 10 s: 50, from 61.5455 s (dc1-firewall power restored), most in 1 s: 12 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 344 frames (172 from 52:54:00:59:f4:01, 172 from 52:54:00:9c:7e:01), most in 10 s: 58, from 37.1355 s (dc1-firewall power restored), most in 1 s: 16 · pass.
- dc2-core2:eth1 · 344 frames (172 from 52:54:00:59:f4:01, 172 from 52:54:00:9c:7e:01), most in 10 s: 58, from 37.1355 s (dc1-firewall power restored), most in 1 s: 16 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 328 frames (164 from 52:54:00:3c:c8:01, 164 from 52:54:00:d7:9d:01), most in 10 s: 50, from 3.89321 s (quiet window), most in 1 s: 8 · pass.
- dc2-dist2:eth1 · 328 frames (164 from 52:54:00:3c:c8:01, 164 from 52:54:00:d7:9d:01), most in 10 s: 50, from 3.89322 s (quiet window), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.690103 to 71.9916 s, dc1-core2 -0.661957 to 72.0292 s, dc1-dist1 -0.619404 to 72.0808 s, dc1-dist2 -0.591681 to 72.1219 s, dc1-firewall -0.564653 to 72.1544 s, dc2-core1 -0.529431 to 72.1883 s, dc2-core2 -0.500011 to 72.2142 s, dc2-dist1 -0.46415 to 72.2522 s, dc2-dist2 -0.439644 to 72.2964 s, dc2-firewall -0.402788 to 72.3469 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.441 | test | firewall-loss started in lab large-mlag |
| -0.713 | state | lab state before the test, try 1: pass |
| -0.690 | dc1-core1 log | script,info networka firewall-loss start |
| -0.662 | dc1-core2 log | script,info networka firewall-loss start |
| -0.619 | dc1-dist1 log | script,info networka firewall-loss start |
| -0.592 | dc1-dist2 log | script,info networka firewall-loss start |
| -0.565 | dc1-firewall log | script,info networka firewall-loss start |
| -0.529 | dc2-core1 log | script,info networka firewall-loss start |
| -0.500 | dc2-core2 log | script,info networka firewall-loss start |
| -0.464 | dc2-dist1 log | script,info networka firewall-loss start |
| -0.440 | dc2-dist2 log | script,info networka firewall-loss start |
| -0.403 | dc2-firewall log | script,info networka firewall-loss start |
| -0.394 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.136 | state | Every switch runs with spanning tree off. pass |
| -0.136 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.136 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.136 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.136 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.119 | capture | started at dc1-core1:eth1 |
| -0.119 | capture | started at dc1-core2:eth1 |
| -0.119 | capture | started at dc1-dist1:eth1 |
| -0.118 | capture | started at dc1-dist2:eth1 |
| -0.118 | capture | started at dc1-service:bond0 |
| -0.118 | capture | started at dc1-traffic:vlan390 |
| -0.068 | capture | started at dc1-traffic:bond0 |
| -0.068 | capture | started at dc2-core1:eth1 |
| -0.068 | capture | started at dc2-core2:eth1 |
| -0.068 | capture | started at dc2-dist1:eth1 |
| -0.068 | capture | started at dc2-dist2:eth1 |
| -0.068 | capture | started at dc2-service:bond0 |
| -0.068 | capture | started at dc2-traffic:bond0 |
| -0.068 | capture | started at dc2-traffic:vlan390 |
| -0.013 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.010 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.316 | quiet window | clean |
| 4.317 | step | Baseline |
| 8.317 | step | dc1-firewall power lost |
| 8.635 | power | cutting power to dc1-firewall |
| 8.650 | dc2-traffic-to-vrrp | 34 pings lost at one ping every 100 ms, traffic stopped for 3.432 to 3.637 s, reply absent at source |
| 8.664 | dc1-core2 log | interface,info firewall link down |
| 8.669 | dc1-core1 log | interface,info firewall link down |
| 8.687 | dc1-traffic-to-vrrp | 34 pings lost at one ping every 100 ms, traffic stopped for 3.436 to 3.64 s, reply absent at source |
| 9.083 | power | dc1-firewall off and all data cables down |
| 9.158 | dc1-core2 log | interface,info ether5 link down |
| 9.219 | dc1-core1 log | interface,info ether5 link down |
| 12.178 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.145 | state | dc1-firewall power lost pass |
| 29.145 | step | dc1-firewall power restored |
| 29.212 | power | restoring power to dc1-firewall |
| 29.451 | dc1-core2 log | interface,info firewall link up |
| 29.459 | dc1-core1 log | interface,info firewall link up |
| 30.107 | power | dc1-firewall running and all data cables up |
| 30.171 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.237 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 40.636 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe32:3e00 via rest-api |
| 44.189 | recovery | full lab state after the power loss of dc1-firewall: fail |
| 46.635 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 46.639 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 51.553 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 67.554 | step | Power recovery |
| 70.554 | steps | last step ended |
| 71.451 | state | check after the steps: pass |
| 71.451 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 71.451 | state | Every switch runs with spanning tree off. pass |
| 71.451 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 71.451 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 71.451 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 71.451 | state | Both cables of every host are eligible in its LACP bond. pass |
| 71.451 | streams | measurement ended; captures wait for final replies |
| 71.963 | stopped | captures and streams stopped |
| 71.992 | dc1-core1 log | script,info networka firewall-loss end |
| 72.029 | dc1-core2 log | script,info networka firewall-loss end |
| 72.081 | dc1-dist1 log | script,info networka firewall-loss end |
| 72.122 | dc1-dist2 log | script,info networka firewall-loss end |
| 72.154 | dc1-firewall log | script,info networka firewall-loss end |
| 72.188 | dc2-core1 log | script,info networka firewall-loss end |
| 72.214 | dc2-core2 log | script,info networka firewall-loss end |
| 72.252 | dc2-dist1 log | script,info networka firewall-loss end |
| 72.296 | dc2-dist2 log | script,info networka firewall-loss end |
| 72.347 | dc2-firewall log | script,info networka firewall-loss end |
| 72.349 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
