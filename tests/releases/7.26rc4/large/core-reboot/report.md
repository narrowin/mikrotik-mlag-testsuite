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
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 6.55372 to 6.758 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 6.55151 to 6.75565 s | fail |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 6.34499 to 6.55203 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 6.44802 to 6.65503 s | fail |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 20 at one ping every 100 ms | 1.97602 to 2.18302 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 19 at one ping every 100 ms | 1.871 to 2.07998 s | pass |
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

- Uptime before dispatch was 72 s. The switch reported 4 s at +7.32837 s.
- Full lab state was pass at +24.3885 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 206 s. The switch reported 4 s at +7.3366 s.
- Full lab state was pass at +24.369 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.529 | test | core-reboot started in lab large-mlag |
| -0.751 | state | lab state before the test, try 1: pass |
| -0.720 | dc1-core1 log | script,info networka core-reboot start |
| -0.680 | dc1-core2 log | script,info networka core-reboot start |
| -0.648 | dc1-dist1 log | script,info networka core-reboot start |
| -0.610 | dc1-dist2 log | script,info networka core-reboot start |
| -0.565 | dc1-firewall log | script,info networka core-reboot start |
| -0.532 | dc2-core1 log | script,info networka core-reboot start |
| -0.484 | dc2-core2 log | script,info networka core-reboot start |
| -0.446 | dc2-dist1 log | script,info networka core-reboot start |
| -0.416 | dc2-dist2 log | script,info networka core-reboot start |
| -0.390 | dc2-firewall log | script,info networka core-reboot start |
| -0.389 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.123 | state | Every switch runs with spanning tree off. pass |
| -0.123 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.123 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.123 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.123 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.067 | capture | started at dc1-service:bond0 |
| -0.067 | capture | started at dc1-traffic:bond0 |
| -0.067 | capture | started at dc1-traffic:vlan390 |
| -0.067 | capture | started at dc2-service:bond0 |
| -0.067 | capture | started at dc2-traffic:bond0 |
| -0.067 | capture | started at dc2-traffic:vlan390 |
| -0.013 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.010 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.002 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.377 | quiet window | clean |
| 4.377 | step | Baseline |
| 8.377 | step | Reboot dc1-core1 |
| 8.492 | reboot | dispatching the reboot to dc1-core1 |
| 8.527 | dc1-core2 log | bridge,warning "bridge" peer rebooted |
| 8.527 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 8.529 | dc1-core1 log | bridge,warning "bridge" peer disconnected |
| 8.529 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 8.535 | reboot | dc1-core1 command returned: accepted |
| 8.653 | dc2-to-dc1-over-dci | 64 pings lost at one ping every 100 ms, traffic stopped for 6.552 to 6.756 s, request absent at destination |
| 8.699 | dc1-to-dc2-over-dci | 64 pings lost at one ping every 100 ms, traffic stopped for 6.554 to 6.758 s, reply absent at source, request absent at destination |
| 17.541 | dc1-to-dc2-over-dci | 58 pings lost at one ping every 100 ms, traffic stopped for 5.929 to 6.136 s, request absent at destination |
| 17.581 | dc2-to-dc1-over-dci | 58 pings lost at one ping every 100 ms, traffic stopped for 5.928 to 6.136 s, request absent at destination |
| 18.142 | recovery | full lab state after reboot of dc1-core1: fail |
| 20.212 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 23.536 | dc1-core1 log | interface,info dist link down |
| 23.538 | dc1-core1 log | interface,info dist link up |
| 23.542 | dc1-core1 log | interface,info firewall link down |
| 23.543 | dc1-core1 log | interface,info firewall link up |
| 23.552 | dc1-core1 log | interface,info dci link down |
| 23.554 | dc1-core1 log | interface,info dci link up |
| 25.523 | recovery | full lab state after reboot of dc1-core1: fail |
| 32.880 | recovery | full lab state after reboot of dc1-core1: pass |
| 48.880 | step | dc1 reboot recovery |
| 51.881 | step | Reboot dc2-core1 |
| 51.990 | reboot | dispatching the reboot to dc2-core1 |
| 52.024 | reboot | dc2-core1 command returned: accepted |
| 52.025 | dc2-core2 log | bridge,warning "bridge" peer rebooted |
| 52.025 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 52.028 | dc2-core1 log | bridge,warning "bridge" peer disconnected |
| 52.028 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 52.165 | dc2-to-dc1-over-dci | 63 pings lost at one ping every 100 ms, traffic stopped for 6.448 to 6.655 s, reply absent at source, request absent at destination |
| 52.221 | dc1-to-dc2-over-dci | 62 pings lost at one ping every 100 ms, traffic stopped for 6.345 to 6.552 s, request absent at destination |
| 59.157 | dc1-traffic-to-vrrp | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.183 s, reply absent at source |
| 59.206 | dc2-traffic-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.871 to 2.08 s, reply absent at source |
| 60.941 | dc1-to-dc2-over-dci | 59 pings lost at one ping every 100 ms, traffic stopped for 6.032 to 6.244 s, request absent at destination |
| 60.989 | dc2-to-dc1-over-dci | 59 pings lost at one ping every 100 ms, traffic stopped for 6.032 to 6.24 s, request absent at destination |
| 61.651 | recovery | full lab state after reboot of dc2-core1: fail |
| 63.576 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 67.035 | dc2-core1 log | interface,info dist link down |
| 67.037 | dc2-core1 log | interface,info dist link up |
| 67.041 | dc2-core1 log | interface,info firewall link down |
| 67.043 | dc2-core1 log | interface,info firewall link up |
| 67.052 | dc2-core1 log | interface,info dci link down |
| 67.054 | dc2-core1 log | interface,info dci link up |
| 69.039 | recovery | full lab state after reboot of dc2-core1: fail |
| 76.359 | recovery | full lab state after reboot of dc2-core1: pass |
| 92.359 | step | dc2 reboot recovery |
| 95.360 | steps | last step ended |
| 96.258 | state | check after the steps: pass |
| 96.258 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 96.258 | state | Every switch runs with spanning tree off. pass |
| 96.258 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 96.258 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 96.258 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 96.258 | state | Both cables of every host are eligible in its LACP bond. pass |
| 96.259 | streams | measurement ended; captures wait for final replies |
| 96.770 | stopped | captures and streams stopped |
| 96.793 | dc1-core1 log | script,info networka core-reboot end |
| 96.821 | dc1-core2 log | script,info networka core-reboot end |
| 96.862 | dc1-dist1 log | script,info networka core-reboot end |
| 96.905 | dc1-dist2 log | script,info networka core-reboot end |
| 96.934 | dc1-firewall log | script,info networka core-reboot end |
| 96.960 | dc2-core1 log | script,info networka core-reboot end |
| 96.995 | dc2-core2 log | script,info networka core-reboot end |
| 97.038 | dc2-dist1 log | script,info networka core-reboot end |
| 97.075 | dc2-dist2 log | script,info networka core-reboot end |
| 97.110 | dc2-firewall log | script,info networka core-reboot end |
| 97.113 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
