# FAIL — firewall-loss

Power off the dc1 firewall, withdraw its data links, and bring it back with a fresh boot. The dc2 firewall must take over the VRRP address, and dc1 must take it back after power returns. The streams between hosts cross no firewall and must continue; the pings to the VRRP address may stop only while the address moves.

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
| dc1-firewall power lost | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |
| dc1-firewall power restored | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| dc1-firewall power restored | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |
| dc1-firewall power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -397.669 | dc2-firewall log | vrrp,info vrrp390 now BACKUP |
| -396.563 | dc1-firewall log | vrrp,info vrrp390 now BACKUP |
| -387.285 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -386.158 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -386.155 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| -336.285 | dc1-core1 log | script,info networka baseline start |
| -336.258 | dc1-core2 log | script,info networka baseline start |
| -336.214 | dc1-dist1 log | script,info networka baseline start |
| -336.188 | dc1-dist2 log | script,info networka baseline start |
| -336.153 | dc1-firewall log | script,info networka baseline start |
| -336.125 | dc2-core1 log | script,info networka baseline start |
| -336.089 | dc2-core2 log | script,info networka baseline start |
| -336.055 | dc2-dist1 log | script,info networka baseline start |
| -336.024 | dc2-dist2 log | script,info networka baseline start |
| -335.986 | dc2-firewall log | script,info networka baseline start |
| -321.870 | dc1-core1 log | script,info networka baseline end |
| -321.846 | dc1-core2 log | script,info networka baseline end |
| -321.809 | dc1-dist1 log | script,info networka baseline end |
| -321.788 | dc1-dist2 log | script,info networka baseline end |
| -321.760 | dc1-firewall log | script,info networka baseline end |
| -321.735 | dc2-core1 log | script,info networka baseline end |
| -321.712 | dc2-core2 log | script,info networka baseline end |
| -321.682 | dc2-dist1 log | script,info networka baseline end |
| -321.659 | dc2-dist2 log | script,info networka baseline end |
| -321.635 | dc2-firewall log | script,info networka baseline end |
| -317.500 | dc1-core1 log | script,info networka core-reboot start |
| -317.461 | dc1-core2 log | script,info networka core-reboot start |
| -317.427 | dc1-dist1 log | script,info networka core-reboot start |
| -317.399 | dc1-dist2 log | script,info networka core-reboot start |
| -317.358 | dc1-firewall log | script,info networka core-reboot start |
| -317.328 | dc2-core1 log | script,info networka core-reboot start |
| -317.288 | dc2-core2 log | script,info networka core-reboot start |
| -317.258 | dc2-dist1 log | script,info networka core-reboot start |
| -317.212 | dc2-dist2 log | script,info networka core-reboot start |
| -317.174 | dc2-firewall log | script,info networka core-reboot start |
| -300.040 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| -300.039 | dc1-core2 log | bridge,warning "bridge" peer link down |
| -245.763 | dc1-core1 log | script,info networka core-reboot end |
| -245.740 | dc1-core2 log | script,info networka core-reboot end |
| -245.718 | dc1-dist1 log | script,info networka core-reboot end |
| -245.696 | dc1-dist2 log | script,info networka core-reboot end |
| -245.672 | dc1-firewall log | script,info networka core-reboot end |
| -245.651 | dc2-core1 log | script,info networka core-reboot end |
| -245.628 | dc2-core2 log | script,info networka core-reboot end |
| -245.606 | dc2-dist1 log | script,info networka core-reboot end |
| -245.585 | dc2-dist2 log | script,info networka core-reboot end |
| -245.561 | dc2-firewall log | script,info networka core-reboot end |
| -123.849 | dc1-core1 log | script,info networka dci-member-loss end |
| -123.812 | dc1-core2 log | script,info networka dci-member-loss end |
| -123.790 | dc1-dist1 log | script,info networka dci-member-loss end |
| -123.768 | dc1-dist2 log | script,info networka dci-member-loss end |
| -123.746 | dc1-firewall log | script,info networka dci-member-loss end |
| -123.723 | dc2-core1 log | script,info networka dci-member-loss end |
| -123.699 | dc2-core2 log | script,info networka dci-member-loss end |
| -123.677 | dc2-dist1 log | script,info networka dci-member-loss end |
| -123.654 | dc2-dist2 log | script,info networka dci-member-loss end |
| -123.631 | dc2-firewall log | script,info networka dci-member-loss end |
| -1.964 | dc1-core1 log | script,info networka distribution-reboot end |
| -1.941 | dc1-core2 log | script,info networka distribution-reboot end |
| -1.920 | dc1-dist1 log | script,info networka distribution-reboot end |
| -1.895 | dc1-dist2 log | script,info networka distribution-reboot end |
| -1.858 | dc1-firewall log | script,info networka distribution-reboot end |
| -1.835 | dc2-core1 log | script,info networka distribution-reboot end |
| -1.814 | dc2-core2 log | script,info networka distribution-reboot end |
| -1.792 | dc2-dist1 log | script,info networka distribution-reboot end |
| -1.769 | dc2-dist2 log | script,info networka distribution-reboot end |
| -1.744 | dc2-firewall log | script,info networka distribution-reboot end |
| 0.000 | test | firewall-loss started in lab large-mlag |
| 0.819 | state | lab state before the test, try 1: fail |
| 6.073 | state | lab state before the test, try 2: fail |
| 11.327 | state | lab state before the test, try 3: fail |
| 16.583 | state | lab state before the test, try 4: fail |
| 21.839 | state | lab state before the test, try 5: fail |
| 27.093 | state | lab state before the test, try 6: fail |
| 32.353 | state | lab state before the test, try 7: fail |
| 37.596 | state | lab state before the test, try 8: fail |
| 42.851 | state | lab state before the test, try 9: fail |
| 48.096 | state | lab state before the test, try 10: fail |
| 53.345 | state | lab state before the test, try 11: fail |
| 58.595 | state | lab state before the test, try 12: fail |
| 63.847 | state | lab state before the test, try 13: fail |
| 69.096 | state | lab state before the test, try 14: fail |
| 74.347 | state | lab state before the test, try 15: fail |
| 79.593 | state | lab state before the test, try 16: fail |
| 84.845 | state | lab state before the test, try 17: fail |
| 90.088 | state | lab state before the test, try 18: fail |
| 95.330 | state | lab state before the test, try 19: fail |
| 100.589 | state | lab state before the test, try 20: fail |
| 105.832 | state | lab state before the test, try 21: fail |
| 111.081 | state | lab state before the test, try 22: fail |
| 116.340 | state | lab state before the test, try 23: fail |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.021 | dc1-core1 log | script,info networka firewall-loss end |
| 120.043 | dc1-core2 log | script,info networka firewall-loss end |
| 120.065 | dc1-dist1 log | script,info networka firewall-loss end |
| 120.088 | dc1-dist2 log | script,info networka firewall-loss end |
| 120.111 | dc1-firewall log | script,info networka firewall-loss end |
| 120.134 | dc2-core1 log | script,info networka firewall-loss end |
| 120.156 | dc2-core2 log | script,info networka firewall-loss end |
| 120.180 | dc2-dist1 log | script,info networka firewall-loss end |
| 120.201 | dc2-dist2 log | script,info networka firewall-loss end |
| 120.223 | dc2-firewall log | script,info networka firewall-loss end |
| 120.225 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
