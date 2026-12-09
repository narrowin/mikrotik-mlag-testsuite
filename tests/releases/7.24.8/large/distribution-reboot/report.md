# FAIL — distribution-reboot

Reboot dc1-dist1 in its MLAG primary role, then dc1-dist2 in its secondary role. The dc1 site stream and both DCI directions must recover through the surviving peer; dc2 must continue.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: dc1-firewall lacp\_member: expected {"actor": {"synchronization": true, "collecting": true, "distributing": true}, "partner": {"synchronization": true, "collecting": true, "distributing": true}}, observed {"actor": {"synchronization": false, "collecting": false, "distributing": false}, "partner": {"synchronization": true, "collecting": false, "distributing": false}}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-dist1 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | unmeasured | unmeasured | error |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc1-dist2 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-dist2 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-dist2 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-dist2 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -275.683 | dc2-firewall log | vrrp,info vrrp390 now BACKUP |
| -274.577 | dc1-firewall log | vrrp,info vrrp390 now BACKUP |
| -265.299 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -264.171 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -264.168 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| -214.299 | dc1-core1 log | script,info networka baseline start |
| -214.272 | dc1-core2 log | script,info networka baseline start |
| -214.228 | dc1-dist1 log | script,info networka baseline start |
| -214.202 | dc1-dist2 log | script,info networka baseline start |
| -214.167 | dc1-firewall log | script,info networka baseline start |
| -214.138 | dc2-core1 log | script,info networka baseline start |
| -214.103 | dc2-core2 log | script,info networka baseline start |
| -214.069 | dc2-dist1 log | script,info networka baseline start |
| -214.038 | dc2-dist2 log | script,info networka baseline start |
| -214.000 | dc2-firewall log | script,info networka baseline start |
| -199.884 | dc1-core1 log | script,info networka baseline end |
| -199.860 | dc1-core2 log | script,info networka baseline end |
| -199.823 | dc1-dist1 log | script,info networka baseline end |
| -199.801 | dc1-dist2 log | script,info networka baseline end |
| -199.774 | dc1-firewall log | script,info networka baseline end |
| -199.749 | dc2-core1 log | script,info networka baseline end |
| -199.726 | dc2-core2 log | script,info networka baseline end |
| -199.696 | dc2-dist1 log | script,info networka baseline end |
| -199.672 | dc2-dist2 log | script,info networka baseline end |
| -199.649 | dc2-firewall log | script,info networka baseline end |
| -195.514 | dc1-core1 log | script,info networka core-reboot start |
| -195.475 | dc1-core2 log | script,info networka core-reboot start |
| -195.441 | dc1-dist1 log | script,info networka core-reboot start |
| -195.413 | dc1-dist2 log | script,info networka core-reboot start |
| -195.372 | dc1-firewall log | script,info networka core-reboot start |
| -195.342 | dc2-core1 log | script,info networka core-reboot start |
| -195.302 | dc2-core2 log | script,info networka core-reboot start |
| -195.272 | dc2-dist1 log | script,info networka core-reboot start |
| -195.226 | dc2-dist2 log | script,info networka core-reboot start |
| -195.188 | dc2-firewall log | script,info networka core-reboot start |
| -178.054 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| -178.053 | dc1-core2 log | bridge,warning "bridge" peer link down |
| -123.777 | dc1-core1 log | script,info networka core-reboot end |
| -123.754 | dc1-core2 log | script,info networka core-reboot end |
| -123.732 | dc1-dist1 log | script,info networka core-reboot end |
| -123.710 | dc1-dist2 log | script,info networka core-reboot end |
| -123.686 | dc1-firewall log | script,info networka core-reboot end |
| -123.665 | dc2-core1 log | script,info networka core-reboot end |
| -123.642 | dc2-core2 log | script,info networka core-reboot end |
| -123.619 | dc2-dist1 log | script,info networka core-reboot end |
| -123.599 | dc2-dist2 log | script,info networka core-reboot end |
| -123.575 | dc2-firewall log | script,info networka core-reboot end |
| -1.863 | dc1-core1 log | script,info networka dci-member-loss end |
| -1.826 | dc1-core2 log | script,info networka dci-member-loss end |
| -1.804 | dc1-dist1 log | script,info networka dci-member-loss end |
| -1.782 | dc1-dist2 log | script,info networka dci-member-loss end |
| -1.760 | dc1-firewall log | script,info networka dci-member-loss end |
| -1.737 | dc2-core1 log | script,info networka dci-member-loss end |
| -1.712 | dc2-core2 log | script,info networka dci-member-loss end |
| -1.691 | dc2-dist1 log | script,info networka dci-member-loss end |
| -1.668 | dc2-dist2 log | script,info networka dci-member-loss end |
| -1.645 | dc2-firewall log | script,info networka dci-member-loss end |
| 0.000 | test | distribution-reboot started in lab large-mlag |
| 0.784 | state | lab state before the test, try 1: fail |
| 6.042 | state | lab state before the test, try 2: fail |
| 11.300 | state | lab state before the test, try 3: fail |
| 16.564 | state | lab state before the test, try 4: fail |
| 21.812 | state | lab state before the test, try 5: fail |
| 27.065 | state | lab state before the test, try 6: fail |
| 32.321 | state | lab state before the test, try 7: fail |
| 37.572 | state | lab state before the test, try 8: fail |
| 42.815 | state | lab state before the test, try 9: fail |
| 48.070 | state | lab state before the test, try 10: fail |
| 53.324 | state | lab state before the test, try 11: fail |
| 58.570 | state | lab state before the test, try 12: fail |
| 63.814 | state | lab state before the test, try 13: fail |
| 69.066 | state | lab state before the test, try 14: fail |
| 74.323 | state | lab state before the test, try 15: fail |
| 79.581 | state | lab state before the test, try 16: fail |
| 84.836 | state | lab state before the test, try 17: fail |
| 90.084 | state | lab state before the test, try 18: fail |
| 95.327 | state | lab state before the test, try 19: fail |
| 100.582 | state | lab state before the test, try 20: fail |
| 105.824 | state | lab state before the test, try 21: fail |
| 111.086 | state | lab state before the test, try 22: fail |
| 116.332 | state | lab state before the test, try 23: fail |
| 120.000 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.022 | dc1-core1 log | script,info networka distribution-reboot end |
| 120.045 | dc1-core2 log | script,info networka distribution-reboot end |
| 120.066 | dc1-dist1 log | script,info networka distribution-reboot end |
| 120.091 | dc1-dist2 log | script,info networka distribution-reboot end |
| 120.128 | dc1-firewall log | script,info networka distribution-reboot end |
| 120.151 | dc2-core1 log | script,info networka distribution-reboot end |
| 120.172 | dc2-core2 log | script,info networka distribution-reboot end |
| 120.194 | dc2-dist1 log | script,info networka distribution-reboot end |
| 120.217 | dc2-dist2 log | script,info networka distribution-reboot end |
| 120.242 | dc2-firewall log | script,info networka distribution-reboot end |
| 120.256 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
