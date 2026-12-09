# ERROR — core-reboot

Reboot the core MLAG primary at dc1, then at dc2, while measuring both sites and both DCI directions. Each reboot must leave the site streams untouched and the DCI must recover through the surviving core.

- The run stopped: Switch recovery exceeded 60 s.
- Reboot of dc1-core1: The full lab state did not recover within the deadline.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | unmeasured | unmeasured | error |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | unmeasured | unmeasured | error |
| dc2 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc2 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc2 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc2 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc2 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |

## Reboot of dc1-core1

Reboot dc1-core1 · error

- Uptime before dispatch was 169 s. The switch reported 10 s at +12.3857 s.
- Full lab state was fail at +57.5383 s, against a 60 s limit.
- The full lab state did not recover within the deadline.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.531 | test | core-reboot started in lab large-mlag |
| -2.738 | state | lab state before the test, try 1: pass |
| -2.708 | dc1-core1 log | script,info networka core-reboot start |
| -2.669 | dc1-core2 log | script,info networka core-reboot start |
| -2.635 | dc1-dist1 log | script,info networka core-reboot start |
| -2.608 | dc1-dist2 log | script,info networka core-reboot start |
| -2.567 | dc1-firewall log | script,info networka core-reboot start |
| -2.536 | dc2-core1 log | script,info networka core-reboot start |
| -2.496 | dc2-core2 log | script,info networka core-reboot start |
| -2.467 | dc2-dist1 log | script,info networka core-reboot start |
| -2.420 | dc2-dist2 log | script,info networka core-reboot start |
| -2.382 | dc2-firewall log | script,info networka core-reboot start |
| -2.375 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.140 | state | check before the steps: pass |
| -0.140 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.140 | state | Every switch runs with spanning tree off. pass |
| -0.140 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.140 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.140 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.140 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.073 | capture | started at dc1-service:bond0 |
| -0.072 | capture | started at dc1-traffic:bond0 |
| -0.072 | capture | started at dc1-traffic:vlan390 |
| -0.072 | capture | started at dc2-service:bond0 |
| -0.072 | capture | started at dc2-traffic:bond0 |
| -0.072 | capture | started at dc2-traffic:vlan390 |
| -0.017 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.012 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.009 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.005 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.004 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.416 | quiet window | clean |
| 4.416 | step | Baseline |
| 8.416 | step | Reboot dc1-core1 |
| 8.493 | reboot | dispatching the reboot to dc1-core1 |
| 8.536 | reboot | dc1-core1 command returned: accepted |
| 14.752 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| 14.753 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 23.050 | recovery | full lab state after reboot of dc1-core1: fail |
| 30.227 | recovery | full lab state after reboot of dc1-core1: fail |
| 37.388 | recovery | full lab state after reboot of dc1-core1: fail |
| 44.542 | recovery | full lab state after reboot of dc1-core1: fail |
| 51.693 | recovery | full lab state after reboot of dc1-core1: fail |
| 58.880 | recovery | full lab state after reboot of dc1-core1: fail |
| 66.031 | recovery | full lab state after reboot of dc1-core1: fail |
| 68.493 | streams | measurement ended; captures wait for final replies |
| 69.007 | stopped | captures and streams stopped |
| 69.007 | run error | Switch recovery exceeded 60 s. |
| 69.029 | dc1-core1 log | script,info networka core-reboot end |
| 69.052 | dc1-core2 log | script,info networka core-reboot end |
| 69.074 | dc1-dist1 log | script,info networka core-reboot end |
| 69.096 | dc1-dist2 log | script,info networka core-reboot end |
| 69.120 | dc1-firewall log | script,info networka core-reboot end |
| 69.141 | dc2-core1 log | script,info networka core-reboot end |
| 69.164 | dc2-core2 log | script,info networka core-reboot end |
| 69.186 | dc2-dist1 log | script,info networka core-reboot end |
| 69.207 | dc2-dist2 log | script,info networka core-reboot end |
| 69.231 | dc2-firewall log | script,info networka core-reboot end |
| 69.233 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
