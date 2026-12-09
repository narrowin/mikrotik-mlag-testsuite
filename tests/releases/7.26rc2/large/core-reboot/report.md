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
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 6.44618 to 6.65033 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 6.4516 to 6.65611 s | fail |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 72 at one ping every 100 ms | 6.968 to 7.17594 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 36 at one ping every 100 ms | 2.60001 to 2.80706 s | pass |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 137 at one ping every 100 ms | 14.1479 to 14.352 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 137 at one ping every 100 ms | 14.1468 to 14.352 s | fail |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 10 at one ping every 100 ms | 0.935038 to 1.14504 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 10 at one ping every 100 ms | 0.936988 to 1.144 s | pass |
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

- Uptime before dispatch was 124 s. The switch reported 9 s at +12.3109 s.
- Full lab state was pass at +21.5618 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 209 s. The switch reported 10 s at +12.3406 s.
- Full lab state was pass at +21.6861 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.450 | test | core-reboot started in lab large-mlag |
| -2.664 | state | lab state before the test, try 1: pass |
| -2.640 | dc1-core1 log | script,info networka core-reboot start |
| -2.612 | dc1-core2 log | script,info networka core-reboot start |
| -2.575 | dc1-dist1 log | script,info networka core-reboot start |
| -2.541 | dc1-dist2 log | script,info networka core-reboot start |
| -2.509 | dc1-firewall log | script,info networka core-reboot start |
| -2.466 | dc2-core1 log | script,info networka core-reboot start |
| -2.427 | dc2-core2 log | script,info networka core-reboot start |
| -2.384 | dc2-dist1 log | script,info networka core-reboot start |
| -2.349 | dc2-dist2 log | script,info networka core-reboot start |
| -2.311 | dc2-firewall log | script,info networka core-reboot start |
| -2.302 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.130 | state | check before the steps: pass |
| -0.130 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.130 | state | Every switch runs with spanning tree off. pass |
| -0.130 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.130 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.130 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.130 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.072 | capture | started at dc1-service:bond0 |
| -0.072 | capture | started at dc1-traffic:bond0 |
| -0.072 | capture | started at dc1-traffic:vlan390 |
| -0.072 | capture | started at dc2-service:bond0 |
| -0.072 | capture | started at dc2-traffic:bond0 |
| -0.072 | capture | started at dc2-traffic:vlan390 |
| -0.018 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.015 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.011 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.006 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.005 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.004 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.446 | quiet window | clean |
| 4.446 | step | Baseline |
| 8.446 | step | Reboot dc1-core1 |
| 8.543 | reboot | dispatching the reboot to dc1-core1 |
| 8.587 | reboot | dc1-core1 command returned: accepted |
| 8.596 | dc1-core2 log | bridge,warning "bridge" peer rebooted |
| 8.597 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 8.751 | dc1-to-dc2-over-dci | 63 pings lost at one ping every 100 ms, traffic stopped for 6.446 to 6.65 s, request absent at destination |
| 8.795 | dc2-to-dc1-over-dci | 63 pings lost at one ping every 100 ms, traffic stopped for 6.452 to 6.656 s, request absent at destination |
| 8.829 | dc1-traffic-to-vrrp | 68 pings lost at one ping every 100 ms, traffic stopped for 6.968 to 7.176 s, late reply, reply absent at source |
| 8.837 | dc2-traffic-to-vrrp | 26 pings lost at one ping every 100 ms, traffic stopped for 2.6 to 2.807 s, reply absent at source |
| 11.484 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 15.597 | dc2-traffic-to-vrrp | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 15.885 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 16.533 | dc2-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.52 s, reply absent at source |
| 17.598 | dc2-to-dc1-over-dci | 58 pings lost at one ping every 100 ms, traffic stopped for 5.929 to 6.132 s, request absent at destination |
| 17.621 | dc1-to-dc2-over-dci | 58 pings lost at one ping every 100 ms, traffic stopped for 5.929 to 6.134 s, request absent at destination |
| 20.248 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 22.966 | recovery | full lab state after reboot of dc1-core1: fail |
| 23.608 | dc1-core1 log | interface,info dist link down |
| 23.610 | dc1-core1 log | interface,info dist link up |
| 23.614 | dc1-core1 log | interface,info firewall link down |
| 23.616 | dc1-core1 log | interface,info firewall link up |
| 23.623 | dc1-core1 log | interface,info dci link down |
| 23.624 | dc1-core1 log | interface,info dci link up |
| 23.701 | dc1-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.52 s, reply absent at source |
| 23.805 | dc2-traffic-to-vrrp | 3 pings lost at one ping every 100 ms, traffic stopped for 0.209 to 0.42 s, reply absent at source |
| 30.105 | recovery | full lab state after reboot of dc1-core1: pass |
| 46.105 | step | dc1 reboot recovery |
| 49.106 | step | Reboot dc2-core1 |
| 49.218 | reboot | dispatching the reboot to dc2-core1 |
| 49.256 | dc2-core2 log | bridge,warning "bridge" peer rebooted |
| 49.257 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 49.258 | dc2-core1 log | bridge,warning "bridge" peer disconnected |
| 49.259 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 49.261 | reboot | dc2-core1 command returned: accepted |
| 49.403 | dc2-to-dc1-over-dci | 137 pings lost at one ping every 100 ms, traffic stopped for 14.147 to 14.352 s, request absent at destination |
| 49.442 | dc1-to-dc2-over-dci | 137 pings lost at one ping every 100 ms, traffic stopped for 14.148 to 14.352 s, request absent at destination |
| 52.519 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 55.948 | dc2-core1 log | interface,info lo link up |
| 55.948 | dc2-core1 log | interface,info mgmt link up |
| 55.948 | dc2-core1 log | interface,info dist link up |
| 55.948 | dc2-core1 log | interface,info firewall link up |
| 55.948 | dc2-core1 log | interface,info dci link up |
| 60.573 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 63.728 | recovery | full lab state after reboot of dc2-core1: fail |
| 63.934 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 63.941 | dc2-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.937 to 1.144 s, reply absent at source |
| 63.950 | dc1-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.935 to 1.145 s, reply absent at source |
| 64.271 | dc2-core1 log | interface,info dist link down |
| 64.272 | dc2-core1 log | interface,info dist link up |
| 64.276 | dc2-core1 log | interface,info firewall link down |
| 64.278 | dc2-core1 log | interface,info firewall link up |
| 64.285 | dc2-core1 log | interface,info dci link down |
| 64.286 | dc2-core1 log | interface,info dci link up |
| 70.904 | recovery | full lab state after reboot of dc2-core1: pass |
| 86.904 | step | dc2 reboot recovery |
| 89.904 | steps | last step ended |
| 92.660 | state | check after the steps: pass |
| 92.660 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 92.660 | state | Every switch runs with spanning tree off. pass |
| 92.660 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 92.660 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 92.660 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 92.660 | state | Both cables of every host are eligible in its LACP bond. pass |
| 92.661 | streams | measurement ended; captures wait for final replies |
| 93.177 | stopped | captures and streams stopped |
| 93.197 | dc1-core1 log | script,info networka core-reboot end |
| 93.220 | dc1-core2 log | script,info networka core-reboot end |
| 93.244 | dc1-dist1 log | script,info networka core-reboot end |
| 93.266 | dc1-dist2 log | script,info networka core-reboot end |
| 93.288 | dc1-firewall log | script,info networka core-reboot end |
| 93.317 | dc2-core1 log | script,info networka core-reboot end |
| 93.343 | dc2-core2 log | script,info networka core-reboot end |
| 93.385 | dc2-dist1 log | script,info networka core-reboot end |
| 93.410 | dc2-dist2 log | script,info networka core-reboot end |
| 93.433 | dc2-firewall log | script,info networka core-reboot end |
| 93.434 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
