# FAIL — core-reboot

Reboot the core MLAG primary at dc1, then at dc2, while measuring both sites and both DCI directions. Each reboot must leave the site streams untouched and the DCI must recover through the surviving core.

- Step Reboot dc1-core1 is fail.
- Step Reboot dc2-core1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 6.65848 to 6.86262 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 6.65749 to 6.86178 s | fail |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 75 at one ping every 100 ms | 6.86401 to 7.07199 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 37 at one ping every 100 ms | 3.0156 to 3.21985 s | pass |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 138 at one ping every 100 ms | 14.2488 to 14.4531 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 138 at one ping every 100 ms | 14.2452 to 14.4494 s | fail |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 14 at one ping every 100 ms | 0.935994 to 1.144 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 14 at one ping every 100 ms | 0.935994 to 1.14301 s | pass |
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

- Uptime before dispatch was 120 s. The switch reported 9 s at +12.3318 s.
- Full lab state was pass at +21.6739 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 210 s. The switch reported 9 s at +12.3179 s.
- Full lab state was pass at +21.6551 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.402 | test | core-reboot started in lab large-mlag |
| -2.680 | state | lab state before the test, try 1: pass |
| -2.643 | dc1-core1 log | script,info networka core-reboot start |
| -2.599 | dc1-core2 log | script,info networka core-reboot start |
| -2.561 | dc1-dist1 log | script,info networka core-reboot start |
| -2.528 | dc1-dist2 log | script,info networka core-reboot start |
| -2.501 | dc1-firewall log | script,info networka core-reboot start |
| -2.462 | dc2-core1 log | script,info networka core-reboot start |
| -2.433 | dc2-core2 log | script,info networka core-reboot start |
| -2.407 | dc2-dist1 log | script,info networka core-reboot start |
| -2.371 | dc2-dist2 log | script,info networka core-reboot start |
| -2.338 | dc2-firewall log | script,info networka core-reboot start |
| -2.334 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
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
| -0.011 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.440 | quiet window | clean |
| 4.440 | step | Baseline |
| 8.440 | step | Reboot dc1-core1 |
| 8.533 | reboot | dispatching the reboot to dc1-core1 |
| 8.571 | dc1-core2 log | bridge,warning "bridge" peer rebooted |
| 8.573 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 8.574 | dc1-core1 log | bridge,warning "bridge" peer disconnected |
| 8.576 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 8.576 | reboot | dc1-core1 command returned: accepted |
| 8.631 | dc1-traffic-to-vrrp | 67 pings lost at one ping every 100 ms, traffic stopped for 6.864 to 7.072 s, late reply, reply absent at source |
| 8.632 | dc2-traffic-to-vrrp | 30 pings lost at one ping every 100 ms, traffic stopped for 3.016 to 3.22 s, reply absent at source |
| 8.733 | dc1-to-dc2-over-dci | 65 pings lost at one ping every 100 ms, traffic stopped for 6.658 to 6.863 s, request absent at destination |
| 8.765 | dc2-to-dc1-over-dci | 65 pings lost at one ping every 100 ms, traffic stopped for 6.657 to 6.862 s, request absent at destination |
| 11.731 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 15.807 | dc2-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 15.807 | dc1-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.309 to 0.52 s, reply absent at source |
| 16.137 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 17.733 | dc2-to-dc1-over-dci | 57 pings lost at one ping every 100 ms, traffic stopped for 5.826 to 6.03 s, request absent at destination |
| 17.802 | dc1-to-dc2-over-dci | 56 pings lost at one ping every 100 ms, traffic stopped for 5.717 to 5.922 s, request absent at destination |
| 20.395 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 23.049 | recovery | full lab state after reboot of dc1-core1: fail |
| 23.579 | dc1-core1 log | interface,info dist link down |
| 23.581 | dc1-core1 log | interface,info dist link up |
| 23.586 | dc1-core1 log | interface,info firewall link down |
| 23.588 | dc1-core1 log | interface,info firewall link up |
| 23.599 | dc1-core1 log | interface,info dci link down |
| 23.601 | dc1-core1 log | interface,info dci link up |
| 23.640 | dc2-traffic-to-vrrp | 3 pings lost at one ping every 100 ms, traffic stopped for 0.207 to 0.416 s, reply absent at source |
| 23.711 | dc1-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 30.207 | recovery | full lab state after reboot of dc1-core1: pass |
| 46.207 | step | dc1 reboot recovery |
| 49.208 | step | Reboot dc2-core1 |
| 49.320 | reboot | dispatching the reboot to dc2-core1 |
| 49.348 | dc2-core2 log | bridge,warning "bridge" peer rebooted |
| 49.351 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 49.351 | dc2-core1 log | bridge,warning "bridge" peer disconnected |
| 49.354 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 49.363 | reboot | dc2-core1 command returned: accepted |
| 49.526 | dc1-to-dc2-over-dci | 138 pings lost at one ping every 100 ms, traffic stopped for 14.249 to 14.453 s, request absent at destination |
| 49.554 | dc2-to-dc1-over-dci | 138 pings lost at one ping every 100 ms, traffic stopped for 14.245 to 14.449 s, reply absent at source, request absent at destination |
| 52.770 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 55.176 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 56.148 | dc2-core1 log | interface,info lo link up |
| 56.148 | dc2-core1 log | interface,info mgmt link up |
| 56.148 | dc2-core1 log | interface,info dist link up |
| 56.148 | dc2-core1 log | interface,info firewall link up |
| 56.148 | dc2-core1 log | interface,info dci link up |
| 57.784 | dc1-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.311 to 0.52 s, reply absent at source |
| 57.791 | dc2-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.525 s, reply absent at source |
| 60.855 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 63.804 | recovery | full lab state after reboot of dc2-core1: fail |
| 64.231 | dc1-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, reply absent at source |
| 64.231 | dc2-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.143 s, reply absent at source |
| 64.362 | dc2-core1 log | interface,info dist link down |
| 64.362 | dc2-core1 log | interface,info dist link up |
| 64.369 | dc2-core1 log | interface,info firewall link down |
| 64.371 | dc2-core1 log | interface,info firewall link up |
| 64.377 | dc2-core1 log | interface,info dci link down |
| 64.378 | dc2-core1 log | interface,info dci link up |
| 70.976 | recovery | full lab state after reboot of dc2-core1: pass |
| 86.976 | step | dc2 reboot recovery |
| 89.976 | steps | last step ended |
| 92.718 | state | check after the steps: pass |
| 92.718 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 92.718 | state | Every switch runs with spanning tree off. pass |
| 92.718 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 92.718 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 92.718 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 92.718 | state | Both cables of every host are eligible in its LACP bond. pass |
| 92.718 | streams | measurement ended; captures wait for final replies |
| 93.231 | stopped | captures and streams stopped |
| 93.268 | dc1-core1 log | script,info networka core-reboot end |
| 93.295 | dc1-core2 log | script,info networka core-reboot end |
| 93.317 | dc1-dist1 log | script,info networka core-reboot end |
| 93.344 | dc1-dist2 log | script,info networka core-reboot end |
| 93.380 | dc1-firewall log | script,info networka core-reboot end |
| 93.421 | dc2-core1 log | script,info networka core-reboot end |
| 93.442 | dc2-core2 log | script,info networka core-reboot end |
| 93.483 | dc2-dist1 log | script,info networka core-reboot end |
| 93.515 | dc2-dist2 log | script,info networka core-reboot end |
| 93.540 | dc2-firewall log | script,info networka core-reboot end |
| 93.542 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
