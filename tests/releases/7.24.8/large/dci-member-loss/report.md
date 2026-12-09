# FAIL — dci-member-loss

Take the DCI member between dc1-core1 and dc2-core1 down and back. The DCI streams must move to the other member; the site streams cross neither core and must continue.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: dc1-firewall lacp\_member: expected {"actor": {"synchronization": true, "collecting": true, "distributing": true}, "partner": {"synchronization": true, "collecting": true, "distributing": true}}, observed {"actor": {"synchronization": false, "collecting": false, "distributing": false}, "partner": {"synchronization": true, "collecting": false, "distributing": false}}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| DCI member down | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| DCI member down | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| DCI member down | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 1 s | unmeasured | unmeasured | error |
| DCI member down | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 1 s | unmeasured | unmeasured | error |
| DCI member down | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| DCI member down | dc2-traffic:vlan390 → 198.18.40.1 | 1 s | unmeasured | unmeasured | error |
| DCI member back | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| DCI member back | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| DCI member back | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 4 s | unmeasured | unmeasured | error |
| DCI member back | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 4 s | unmeasured | unmeasured | error |
| DCI member back | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| DCI member back | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | every | must\_not heartbeat timeout | error | error |
| DCI member down | dc1-core1 unproven | must ether4 link down | error | error |
| DCI member down | dc2-core1 unproven | must ether4 link down | error | error |
| DCI member back | dc1-core1 unproven | must ether4 link up | error | error |
| DCI member back | dc2-core1 unproven | must ether4 link up | error | error |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -153.797 | dc2-firewall log | vrrp,info vrrp390 now BACKUP |
| -152.691 | dc1-firewall log | vrrp,info vrrp390 now BACKUP |
| -143.413 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -142.285 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -142.282 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| -92.412 | dc1-core1 log | script,info networka baseline start |
| -92.386 | dc1-core2 log | script,info networka baseline start |
| -92.342 | dc1-dist1 log | script,info networka baseline start |
| -92.316 | dc1-dist2 log | script,info networka baseline start |
| -92.280 | dc1-firewall log | script,info networka baseline start |
| -92.252 | dc2-core1 log | script,info networka baseline start |
| -92.217 | dc2-core2 log | script,info networka baseline start |
| -92.183 | dc2-dist1 log | script,info networka baseline start |
| -92.152 | dc2-dist2 log | script,info networka baseline start |
| -92.114 | dc2-firewall log | script,info networka baseline start |
| -77.998 | dc1-core1 log | script,info networka baseline end |
| -77.974 | dc1-core2 log | script,info networka baseline end |
| -77.937 | dc1-dist1 log | script,info networka baseline end |
| -77.915 | dc1-dist2 log | script,info networka baseline end |
| -77.888 | dc1-firewall log | script,info networka baseline end |
| -77.863 | dc2-core1 log | script,info networka baseline end |
| -77.840 | dc2-core2 log | script,info networka baseline end |
| -77.810 | dc2-dist1 log | script,info networka baseline end |
| -77.786 | dc2-dist2 log | script,info networka baseline end |
| -77.763 | dc2-firewall log | script,info networka baseline end |
| -73.627 | dc1-core1 log | script,info networka core-reboot start |
| -73.589 | dc1-core2 log | script,info networka core-reboot start |
| -73.555 | dc1-dist1 log | script,info networka core-reboot start |
| -73.527 | dc1-dist2 log | script,info networka core-reboot start |
| -73.486 | dc1-firewall log | script,info networka core-reboot start |
| -73.456 | dc2-core1 log | script,info networka core-reboot start |
| -73.415 | dc2-core2 log | script,info networka core-reboot start |
| -73.386 | dc2-dist1 log | script,info networka core-reboot start |
| -73.340 | dc2-dist2 log | script,info networka core-reboot start |
| -73.302 | dc2-firewall log | script,info networka core-reboot start |
| -56.168 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| -56.167 | dc1-core2 log | bridge,warning "bridge" peer link down |
| -1.891 | dc1-core1 log | script,info networka core-reboot end |
| -1.868 | dc1-core2 log | script,info networka core-reboot end |
| -1.846 | dc1-dist1 log | script,info networka core-reboot end |
| -1.824 | dc1-dist2 log | script,info networka core-reboot end |
| -1.800 | dc1-firewall log | script,info networka core-reboot end |
| -1.779 | dc2-core1 log | script,info networka core-reboot end |
| -1.756 | dc2-core2 log | script,info networka core-reboot end |
| -1.733 | dc2-dist1 log | script,info networka core-reboot end |
| -1.712 | dc2-dist2 log | script,info networka core-reboot end |
| -1.688 | dc2-firewall log | script,info networka core-reboot end |
| 0.000 | test | dci-member-loss started in lab large-mlag |
| 0.812 | state | lab state before the test, try 1: fail |
| 6.067 | state | lab state before the test, try 2: fail |
| 11.319 | state | lab state before the test, try 3: fail |
| 16.575 | state | lab state before the test, try 4: fail |
| 21.829 | state | lab state before the test, try 5: fail |
| 27.087 | state | lab state before the test, try 6: fail |
| 32.353 | state | lab state before the test, try 7: fail |
| 37.608 | state | lab state before the test, try 8: fail |
| 42.874 | state | lab state before the test, try 9: fail |
| 48.132 | state | lab state before the test, try 10: fail |
| 53.374 | state | lab state before the test, try 11: fail |
| 58.630 | state | lab state before the test, try 12: fail |
| 63.896 | state | lab state before the test, try 13: fail |
| 69.153 | state | lab state before the test, try 14: fail |
| 74.404 | state | lab state before the test, try 15: fail |
| 79.661 | state | lab state before the test, try 16: fail |
| 84.918 | state | lab state before the test, try 17: fail |
| 90.173 | state | lab state before the test, try 18: fail |
| 95.429 | state | lab state before the test, try 19: fail |
| 100.683 | state | lab state before the test, try 20: fail |
| 105.945 | state | lab state before the test, try 21: fail |
| 111.188 | state | lab state before the test, try 22: fail |
| 116.442 | state | lab state before the test, try 23: fail |
| 120.000 | state | start deadline of 120 s passed |
| 120.001 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.024 | dc1-core1 log | script,info networka dci-member-loss end |
| 120.061 | dc1-core2 log | script,info networka dci-member-loss end |
| 120.082 | dc1-dist1 log | script,info networka dci-member-loss end |
| 120.104 | dc1-dist2 log | script,info networka dci-member-loss end |
| 120.127 | dc1-firewall log | script,info networka dci-member-loss end |
| 120.150 | dc2-core1 log | script,info networka dci-member-loss end |
| 120.174 | dc2-core2 log | script,info networka dci-member-loss end |
| 120.195 | dc2-dist1 log | script,info networka dci-member-loss end |
| 120.218 | dc2-dist2 log | script,info networka dci-member-loss end |
| 120.241 | dc2-firewall log | script,info networka dci-member-loss end |
| 120.257 | switch log | marker 'networka dci-member-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
