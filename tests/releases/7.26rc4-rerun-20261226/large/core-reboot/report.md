# FAIL — core-reboot

Reboot the core MLAG primary at dc1, then at dc2, while measuring both sites and both DCI directions. Each reboot must leave the site streams untouched and the DCI must recover through the surviving core.

- Step Baseline is fail.
- Step Reboot dc1-core1 is fail.
- Step Reboot dc2-core1 is fail.
- Frame-rate check dc1-core-peer-link-sync: dc1-core1:eth1: 4896 frames in 10 s, above the limit of 300, dc1-core2:eth1: 4893 frames in 10 s, above the limit of 300.
- Frame-rate check dc2-core-peer-link-sync: dc2-core1:eth1: 5610 frames in 10 s, above the limit of 300, dc2-core2:eth1: 5610 frames in 10 s, above the limit of 300.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 11 at one ping every 100 ms | 0.519029 to 0.728017 s | fail |
| Reboot dc1-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 79 at one ping every 100 ms | 8.11301 to 8.32002 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 78 at one ping every 100 ms | 8.00701 to 8.21358 s | fail |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 9 at one ping every 100 ms | 0.416035 to 0.62402 s | pass |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 74 at one ping every 100 ms | 7.593 to 7.79918 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 73 at one ping every 100 ms | 7.488 to 7.69601 s | fail |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Reboot of dc1-core1

Reboot dc1-core1 · pass

- Uptime before dispatch was 166 s. The switch reported 4 s at +7.3261 s.
- Full lab state was pass at +16.9534 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 157 s. The switch reported 5 s at +7.35138 s.
- Full lab state was pass at +17.0872 s, against a 60 s limit.

## Frame-rate check · dc1-core-peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 5246 frames (2634 from 52:54:00:39:71:01, 2612 from 52:54:00:53:c3:01), most in 10 s: 4896, from -0.131785 s (before the quiet window), most in 1 s: 574 · fail: 4896 frames in 10 s, above the limit of 300.
- dc1-core2:eth1 · 5243 frames (2631 from 52:54:00:39:71:01, 2612 from 52:54:00:53:c3:01), most in 10 s: 4893, from -0.111139 s (before the quiet window), most in 1 s: 574 · fail: 4893 frames in 10 s, above the limit of 300.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 390 frames (195 from 52:54:00:68:37:01, 195 from 52:54:00:d1:f2:01), most in 10 s: 58, from 45.3835 s (Reboot dc2-core1), most in 1 s: 14 · pass.
- dc1-dist2:eth1 · 390 frames (195 from 52:54:00:68:37:01, 195 from 52:54:00:d1:f2:01), most in 10 s: 58, from 45.3835 s (Reboot dc2-core1), most in 1 s: 14 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**fail** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 25233 frames (12623 from 52:54:00:4c:a6:01, 12610 from 52:54:00:f1:2c:01), most in 10 s: 5610, from -0.105822 s (before the quiet window), most in 1 s: 570 · fail: 5610 frames in 10 s, above the limit of 300.
- dc2-core2:eth1 · 25230 frames (12623 from 52:54:00:4c:a6:01, 12607 from 52:54:00:f1:2c:01), most in 10 s: 5610, from -0.105827 s (before the quiet window), most in 1 s: 571 · fail: 5610 frames in 10 s, above the limit of 300.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 380 frames (190 from 52:54:00:15:4d:01, 190 from 52:54:00:99:ba:01), most in 10 s: 56, from 40.3244 s (Reboot dc1-core1), most in 1 s: 12 · pass.
- dc2-dist2:eth1 · 380 frames (190 from 52:54:00:15:4d:01, 190 from 52:54:00:99:ba:01), most in 10 s: 56, from 40.3244 s (Reboot dc1-core1), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.711453 to 82.1416 s, dc1-core2 -0.67091 to 82.1771 s, dc1-dist1 -0.628769 to 82.2135 s, dc1-dist2 -0.586317 to 82.2556 s, dc1-firewall -0.551045 to 82.2926 s, dc2-core1 -0.519901 to 82.3251 s, dc2-core2 -0.487553 to 82.3529 s, dc2-dist1 -0.460845 to 82.3875 s, dc2-dist2 -0.430941 to 82.4276 s, dc2-firewall -0.400337 to 82.4605 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.508 | test | core-reboot started in lab large-mlag |
| -0.736 | state | lab state before the test, try 1: pass |
| -0.711 | dc1-core1 log | script,info networka core-reboot start |
| -0.671 | dc1-core2 log | script,info networka core-reboot start |
| -0.629 | dc1-dist1 log | script,info networka core-reboot start |
| -0.586 | dc1-dist2 log | script,info networka core-reboot start |
| -0.551 | dc1-firewall log | script,info networka core-reboot start |
| -0.520 | dc2-core1 log | script,info networka core-reboot start |
| -0.488 | dc2-core2 log | script,info networka core-reboot start |
| -0.461 | dc2-dist1 log | script,info networka core-reboot start |
| -0.431 | dc2-dist2 log | script,info networka core-reboot start |
| -0.400 | dc2-firewall log | script,info networka core-reboot start |
| -0.397 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.140 | state | Every switch runs with spanning tree off. pass |
| -0.140 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.140 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.140 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.120 | capture | started at dc1-core1:eth1 |
| -0.120 | capture | started at dc1-core2:eth1 |
| -0.120 | capture | started at dc1-dist1:eth1 |
| -0.069 | capture | started at dc1-dist2:eth1 |
| -0.069 | capture | started at dc1-service:bond0 |
| -0.069 | capture | started at dc1-traffic:bond0 |
| -0.069 | capture | started at dc1-traffic:vlan390 |
| -0.069 | capture | started at dc2-core1:eth1 |
| -0.069 | capture | started at dc2-core2:eth1 |
| -0.069 | capture | started at dc2-dist1:eth1 |
| -0.069 | capture | started at dc2-dist2:eth1 |
| -0.069 | capture | started at dc2-service:bond0 |
| -0.069 | capture | started at dc2-traffic:bond0 |
| -0.069 | capture | started at dc2-traffic:vlan390 |
| -0.014 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.428 | quiet window | clean |
| 4.428 | step | Baseline |
| 4.942 | dc2-traffic-to-vrrp | 6 pings lost at one ping every 100 ms, traffic stopped for 0.519 to 0.728 s, reply absent at source |
| 5.669 | dc2-traffic-to-vrrp | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.623 s, reply absent at source |
| 8.428 | step | Reboot dc1-core1 |
| 8.538 | reboot | dispatching the reboot to dc1-core1 |
| 8.582 | reboot | dc1-core1 command returned: accepted |
| 8.741 | dc1-to-dc2-over-dci | 79 pings lost at one ping every 100 ms, traffic stopped for 8.113 to 8.32 s, request absent at destination |
| 8.774 | dc2-to-dc1-over-dci | 78 pings lost at one ping every 100 ms, traffic stopped for 8.007 to 8.214 s, request absent at destination |
| 15.121 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| 15.122 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 16.130 | dc1-core1 log | interface,info dist link down |
| 16.130 | dc1-core1 log | interface,info dist link up |
| 16.133 | dc1-core1 log | interface,info firewall link down |
| 16.133 | dc1-core1 log | interface,info firewall link up |
| 16.143 | dc1-core1 log | interface,info dci link down |
| 16.143 | dc1-core1 log | interface,info dci link up |
| 18.181 | recovery | full lab state after reboot of dc1-core1: fail |
| 25.492 | recovery | full lab state after reboot of dc1-core1: pass |
| 37.749 | dc2-traffic-to-vrrp | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, reply absent at source |
| 38.061 | dc2-traffic-to-vrrp | 5 pings lost at one ping every 100 ms, traffic stopped for 0.416 to 0.624 s, reply absent at source |
| 38.789 | dc2-traffic-to-vrrp | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 39.198 | dc2-traffic-to-vrrp | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, reply absent at source |
| 41.492 | step | dc1 reboot recovery |
| 44.492 | step | Reboot dc2-core1 |
| 44.611 | reboot | dispatching the reboot to dc2-core1 |
| 44.654 | reboot | dc2-core1 command returned: accepted |
| 44.813 | dc1-to-dc2-over-dci | 74 pings lost at one ping every 100 ms, traffic stopped for 7.593 to 7.799 s, request absent at destination |
| 44.845 | dc2-to-dc1-over-dci | 73 pings lost at one ping every 100 ms, traffic stopped for 7.488 to 7.696 s, request absent at destination |
| 50.689 | dc2-core2 log | bridge,warning "bridge" peer disconnected |
| 50.689 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 50.956 | dc2-core1 log | interface,info lo link up |
| 50.956 | dc2-core1 log | interface,info mgmt link up |
| 50.956 | dc2-core1 log | interface,info dist link up |
| 50.956 | dc2-core1 log | interface,info firewall link up |
| 50.956 | dc2-core1 log | interface,info dci link up |
| 51.695 | dc2-core1 log | interface,info dist link down |
| 51.697 | dc2-core1 log | interface,info dist link up |
| 51.705 | dc2-core1 log | interface,info firewall link down |
| 51.707 | dc2-core1 log | interface,info firewall link up |
| 51.716 | dc2-core1 log | interface,info dci link down |
| 51.718 | dc2-core1 log | interface,info dci link up |
| 54.321 | recovery | full lab state after reboot of dc2-core1: fail |
| 61.698 | recovery | full lab state after reboot of dc2-core1: pass |
| 77.698 | step | dc2 reboot recovery |
| 80.699 | steps | last step ended |
| 81.597 | state | check after the steps: pass |
| 81.597 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 81.597 | state | Every switch runs with spanning tree off. pass |
| 81.597 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 81.597 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 81.597 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 81.597 | state | Both cables of every host are eligible in its LACP bond. pass |
| 81.598 | streams | measurement ended; captures wait for final replies |
| 82.110 | stopped | captures and streams stopped |
| 82.142 | dc1-core1 log | script,info networka core-reboot end |
| 82.177 | dc1-core2 log | script,info networka core-reboot end |
| 82.214 | dc1-dist1 log | script,info networka core-reboot end |
| 82.256 | dc1-dist2 log | script,info networka core-reboot end |
| 82.293 | dc1-firewall log | script,info networka core-reboot end |
| 82.325 | dc2-core1 log | script,info networka core-reboot end |
| 82.353 | dc2-core2 log | script,info networka core-reboot end |
| 82.388 | dc2-dist1 log | script,info networka core-reboot end |
| 82.428 | dc2-dist2 log | script,info networka core-reboot end |
| 82.460 | dc2-firewall log | script,info networka core-reboot end |
| 82.462 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
