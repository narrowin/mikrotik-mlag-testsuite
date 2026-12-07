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
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 7.2776 to 7.48127 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 7.2774 to 7.48117 s | fail |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 68 at one ping every 100 ms | 6.96726 to 7.17285 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 30 at one ping every 100 ms | 2.60277 to 2.80629 s | pass |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 7.38563 to 7.59022 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 7.38517 to 7.58966 s | fail |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 10 at one ping every 100 ms | 0.935998 to 1.144 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 13 at one ping every 100 ms | 1.24802 to 1.45272 s | pass |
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

- Uptime before dispatch was 131 s. The switch reported 11 s at +14.4213 s.
- Full lab state was pass at +23.7494 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 219 s. The switch reported 11 s at +14.359 s.
- Full lab state was pass at +23.7032 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.488 | test | core-reboot started in lab large-mlag |
| -2.641 | state | lab state before the test, try 1: pass |
| -2.615 | dc1-core1 log | script,info networka core-reboot start |
| -2.588 | dc1-core2 log | script,info networka core-reboot start |
| -2.564 | dc1-dist1 log | script,info networka core-reboot start |
| -2.539 | dc1-dist2 log | script,info networka core-reboot start |
| -2.498 | dc1-firewall log | script,info networka core-reboot start |
| -2.455 | dc2-core1 log | script,info networka core-reboot start |
| -2.429 | dc2-core2 log | script,info networka core-reboot start |
| -2.394 | dc2-dist1 log | script,info networka core-reboot start |
| -2.359 | dc2-dist2 log | script,info networka core-reboot start |
| -2.322 | dc2-firewall log | script,info networka core-reboot start |
| -2.314 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.132 | state | check before the steps: pass |
| -0.132 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.132 | state | Every switch runs with spanning tree off. pass |
| -0.132 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.132 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.132 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.132 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.074 | capture | started at dc1-service:bond0 |
| -0.074 | capture | started at dc1-traffic:bond0 |
| -0.074 | capture | started at dc1-traffic:vlan390 |
| -0.074 | capture | started at dc2-service:bond0 |
| -0.073 | capture | started at dc2-traffic:bond0 |
| -0.073 | capture | started at dc2-traffic:vlan390 |
| -0.018 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.014 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.010 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.625 | quiet window | clean |
| 4.625 | step | Baseline |
| 8.626 | step | Reboot dc1-core1 |
| 8.761 | reboot | dispatching the reboot to dc1-core1 |
| 8.803 | dc1-core2 log | bridge,warning "bridge" peer rebooted |
| 8.804 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 8.804 | reboot | dc1-core1 command returned: accepted |
| 8.808 | dc1-core1 log | bridge,warning "bridge" peer disconnected |
| 8.809 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 8.954 | dc1-to-dc2-over-dci | 71 pings lost at one ping every 100 ms, traffic stopped for 7.278 to 7.481 s, request absent at destination |
| 8.954 | dc2-to-dc1-over-dci | 71 pings lost at one ping every 100 ms, traffic stopped for 7.277 to 7.481 s, request absent at destination |
| 9.045 | dc2-traffic-to-vrrp | 26 pings lost at one ping every 100 ms, traffic stopped for 2.603 to 2.806 s, reply absent at source |
| 9.095 | dc1-traffic-to-vrrp | 68 pings lost at one ping every 100 ms, traffic stopped for 6.967 to 7.173 s, reply absent at source |
| 11.707 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 16.106 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 16.726 | dc2-traffic-to-vrrp | 4 pings lost at one ping every 100 ms, traffic stopped for 0.313 to 0.517 s, reply absent at source |
| 17.244 | dc1-core1 log | interface,info lo link up |
| 17.244 | dc1-core1 log | interface,info mgmt link up |
| 17.244 | dc1-core1 log | interface,info dist link up |
| 17.244 | dc1-core1 log | interface,info firewall link up |
| 17.244 | dc1-core1 log | interface,info dci link up |
| 18.547 | dc2-to-dc1-over-dci | 51 pings lost at one ping every 100 ms, traffic stopped for 5.203 to 5.408 s, request absent at destination |
| 18.548 | dc1-to-dc2-over-dci | 51 pings lost at one ping every 100 ms, traffic stopped for 5.202 to 5.408 s, request absent at destination |
| 21.960 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 23.820 | dc1-core1 log | interface,info dist link down |
| 23.820 | dc1-core1 log | interface,info dist link up |
| 23.829 | dc1-core1 log | interface,info firewall link down |
| 23.830 | dc1-core1 log | interface,info firewall link up |
| 23.840 | dc1-core1 log | interface,info dci link down |
| 23.841 | dc1-core1 log | interface,info dci link up |
| 25.326 | recovery | full lab state after reboot of dc1-core1: fail |
| 32.510 | recovery | full lab state after reboot of dc1-core1: pass |
| 48.511 | step | dc1 reboot recovery |
| 51.511 | step | Reboot dc2-core1 |
| 51.626 | reboot | dispatching the reboot to dc2-core1 |
| 51.668 | dc2-core2 log | bridge,warning "bridge" peer rebooted |
| 51.670 | reboot | dc2-core1 command returned: accepted |
| 51.670 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 51.673 | dc2-core1 log | bridge,warning "bridge" peer disconnected |
| 51.676 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 51.838 | dc1-to-dc2-over-dci | 72 pings lost at one ping every 100 ms, traffic stopped for 7.386 to 7.59 s, request absent at destination |
| 51.838 | dc2-to-dc1-over-dci | 72 pings lost at one ping every 100 ms, traffic stopped for 7.385 to 7.59 s, request absent at destination |
| 54.747 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 58.155 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 59.831 | dc2-traffic-to-vrrp | 13 pings lost at one ping every 100 ms, traffic stopped for 1.248 to 1.453 s, reply absent at source |
| 60.207 | dc1-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.936 to 1.144 s, reply absent at source |
| 61.543 | dc2-to-dc1-over-dci | 50 pings lost at one ping every 100 ms, traffic stopped for 5.095 to 5.301 s, request absent at destination |
| 61.543 | dc1-to-dc2-over-dci | 50 pings lost at one ping every 100 ms, traffic stopped for 5.095 to 5.3 s, request absent at destination |
| 64.860 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 66.679 | dc2-core1 log | interface,info dist link down |
| 66.679 | dc2-core1 log | interface,info dist link up |
| 66.685 | dc2-core1 log | interface,info firewall link down |
| 66.685 | dc2-core1 log | interface,info firewall link up |
| 66.691 | dc2-core1 log | interface,info dci link down |
| 66.693 | dc2-core1 log | interface,info dci link up |
| 68.158 | recovery | full lab state after reboot of dc2-core1: fail |
| 75.329 | recovery | full lab state after reboot of dc2-core1: pass |
| 91.330 | step | dc2 reboot recovery |
| 94.330 | steps | last step ended |
| 97.089 | state | check after the steps: pass |
| 97.089 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 97.089 | state | Every switch runs with spanning tree off. pass |
| 97.089 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 97.089 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 97.089 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 97.089 | state | Both cables of every host are eligible in its LACP bond. pass |
| 97.089 | streams | measurement ended; captures wait for final replies |
| 97.601 | stopped | captures and streams stopped |
| 97.636 | dc1-core1 log | script,info networka core-reboot end |
| 97.667 | dc1-core2 log | script,info networka core-reboot end |
| 97.688 | dc1-dist1 log | script,info networka core-reboot end |
| 97.711 | dc1-dist2 log | script,info networka core-reboot end |
| 97.740 | dc1-firewall log | script,info networka core-reboot end |
| 97.777 | dc2-core1 log | script,info networka core-reboot end |
| 97.805 | dc2-core2 log | script,info networka core-reboot end |
| 97.832 | dc2-dist1 log | script,info networka core-reboot end |
| 97.868 | dc2-dist2 log | script,info networka core-reboot end |
| 97.896 | dc2-firewall log | script,info networka core-reboot end |
| 97.898 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
