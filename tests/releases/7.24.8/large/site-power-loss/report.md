# FAIL — site-power-loss

Cut power to the whole dc1 site at once: both cores, both distribution switches, the firewall and both hosts. dc2 must keep forwarding inside its site, and the dc2 firewall must take over the VRRP address. After power returns, dc1 must boot, rejoin the DCI and take the VRRP address back.

- The devices showed a state other than the expected one on try 23, the last before the 120 s start deadline: dc1-firewall lacp\_member: expected {"actor": {"synchronization": true, "collecting": true, "distributing": true}, "partner": {"synchronization": true, "collecting": true, "distributing": true}}, observed {"actor": {"synchronization": false, "collecting": false, "distributing": false}, "partner": {"synchronization": true, "collecting": false, "distributing": false}}.
- The state before the test was not checked.
- The run stopped before the switch log window started, so the log rules are not judged.
- The run stopped: The lab state checks did not pass within the 120 s start deadline

## Forwarding and failover during power loss

**dc1 power lost**

Expected: The dc2 cores see both DCI members go down, dc2 keeps forwarding its site VLAN and the dc2 firewall becomes VRRP master.

| Stream | Measured outage | Limit | Lost pings | Verdict |
| --- | --- | --- | --- | --- |
| dc2-traffic-to-dc2-service | unmeasured | 0 s | unmeasured | error |
| dc2-traffic-to-vrrp | unmeasured | 4 s | unmeasured | error |

## Traffic details

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Baseline | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Baseline | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| dc1 power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1 power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |
| dc1 power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| dc1 power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | unmeasured | unmeasured | error |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | unmeasured | unmeasured | error |

## Intentional interruptions

These measured interruptions include deliberate host silence or power loss at a host. The combined interruption limits remain in force; they are not failover limits for a path that should stay available. Recovery is checked separately below.

| Step | Stream | Cause | Combined limit | Total lost pings | Longest measured interruption | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| dc1 power lost | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power lost | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power restored | dc1-traffic:bond0 → dc1-service:bond0 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | Host power loss | 216 s | unmeasured | unmeasured | error |
| dc1 power restored | dc1-traffic:vlan390 → 198.18.40.1 | Host power loss | 216 s | unmeasured | unmeasured | error |

## State checks

## Restart and rejoin after power returns

Boot and rejoin times start at power-on dispatch.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -519.605 | dc2-firewall log | vrrp,info vrrp390 now BACKUP |
| -518.499 | dc1-firewall log | vrrp,info vrrp390 now BACKUP |
| -509.222 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -508.094 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| -508.091 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| -458.221 | dc1-core1 log | script,info networka baseline start |
| -458.194 | dc1-core2 log | script,info networka baseline start |
| -458.151 | dc1-dist1 log | script,info networka baseline start |
| -458.125 | dc1-dist2 log | script,info networka baseline start |
| -458.089 | dc1-firewall log | script,info networka baseline start |
| -458.061 | dc2-core1 log | script,info networka baseline start |
| -458.026 | dc2-core2 log | script,info networka baseline start |
| -457.991 | dc2-dist1 log | script,info networka baseline start |
| -457.961 | dc2-dist2 log | script,info networka baseline start |
| -457.922 | dc2-firewall log | script,info networka baseline start |
| -443.807 | dc1-core1 log | script,info networka baseline end |
| -443.782 | dc1-core2 log | script,info networka baseline end |
| -443.746 | dc1-dist1 log | script,info networka baseline end |
| -443.724 | dc1-dist2 log | script,info networka baseline end |
| -443.696 | dc1-firewall log | script,info networka baseline end |
| -443.672 | dc2-core1 log | script,info networka baseline end |
| -443.649 | dc2-core2 log | script,info networka baseline end |
| -443.619 | dc2-dist1 log | script,info networka baseline end |
| -443.595 | dc2-dist2 log | script,info networka baseline end |
| -443.572 | dc2-firewall log | script,info networka baseline end |
| -439.436 | dc1-core1 log | script,info networka core-reboot start |
| -439.397 | dc1-core2 log | script,info networka core-reboot start |
| -439.364 | dc1-dist1 log | script,info networka core-reboot start |
| -439.336 | dc1-dist2 log | script,info networka core-reboot start |
| -439.295 | dc1-firewall log | script,info networka core-reboot start |
| -439.265 | dc2-core1 log | script,info networka core-reboot start |
| -439.224 | dc2-core2 log | script,info networka core-reboot start |
| -439.195 | dc2-dist1 log | script,info networka core-reboot start |
| -439.149 | dc2-dist2 log | script,info networka core-reboot start |
| -439.111 | dc2-firewall log | script,info networka core-reboot start |
| -421.977 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| -421.976 | dc1-core2 log | bridge,warning "bridge" peer link down |
| -367.699 | dc1-core1 log | script,info networka core-reboot end |
| -367.677 | dc1-core2 log | script,info networka core-reboot end |
| -367.654 | dc1-dist1 log | script,info networka core-reboot end |
| -367.633 | dc1-dist2 log | script,info networka core-reboot end |
| -367.609 | dc1-firewall log | script,info networka core-reboot end |
| -367.587 | dc2-core1 log | script,info networka core-reboot end |
| -367.565 | dc2-core2 log | script,info networka core-reboot end |
| -367.542 | dc2-dist1 log | script,info networka core-reboot end |
| -367.521 | dc2-dist2 log | script,info networka core-reboot end |
| -367.497 | dc2-firewall log | script,info networka core-reboot end |
| -245.785 | dc1-core1 log | script,info networka dci-member-loss end |
| -245.748 | dc1-core2 log | script,info networka dci-member-loss end |
| -245.726 | dc1-dist1 log | script,info networka dci-member-loss end |
| -245.704 | dc1-dist2 log | script,info networka dci-member-loss end |
| -245.682 | dc1-firewall log | script,info networka dci-member-loss end |
| -245.659 | dc2-core1 log | script,info networka dci-member-loss end |
| -245.635 | dc2-core2 log | script,info networka dci-member-loss end |
| -245.614 | dc2-dist1 log | script,info networka dci-member-loss end |
| -245.590 | dc2-dist2 log | script,info networka dci-member-loss end |
| -245.567 | dc2-firewall log | script,info networka dci-member-loss end |
| -123.901 | dc1-core1 log | script,info networka distribution-reboot end |
| -123.877 | dc1-core2 log | script,info networka distribution-reboot end |
| -123.856 | dc1-dist1 log | script,info networka distribution-reboot end |
| -123.832 | dc1-dist2 log | script,info networka distribution-reboot end |
| -123.795 | dc1-firewall log | script,info networka distribution-reboot end |
| -123.771 | dc2-core1 log | script,info networka distribution-reboot end |
| -123.750 | dc2-core2 log | script,info networka distribution-reboot end |
| -123.729 | dc2-dist1 log | script,info networka distribution-reboot end |
| -123.705 | dc2-dist2 log | script,info networka distribution-reboot end |
| -123.681 | dc2-firewall log | script,info networka distribution-reboot end |
| -1.916 | dc1-core1 log | script,info networka firewall-loss end |
| -1.893 | dc1-core2 log | script,info networka firewall-loss end |
| -1.871 | dc1-dist1 log | script,info networka firewall-loss end |
| -1.849 | dc1-dist2 log | script,info networka firewall-loss end |
| -1.826 | dc1-firewall log | script,info networka firewall-loss end |
| -1.802 | dc2-core1 log | script,info networka firewall-loss end |
| -1.780 | dc2-core2 log | script,info networka firewall-loss end |
| -1.757 | dc2-dist1 log | script,info networka firewall-loss end |
| -1.735 | dc2-dist2 log | script,info networka firewall-loss end |
| -1.713 | dc2-firewall log | script,info networka firewall-loss end |
| 0.000 | test | site-power-loss started in lab large-mlag |
| 0.738 | state | lab state before the test, try 1: fail |
| 5.988 | state | lab state before the test, try 2: fail |
| 11.237 | state | lab state before the test, try 3: fail |
| 16.489 | state | lab state before the test, try 4: fail |
| 21.743 | state | lab state before the test, try 5: fail |
| 26.994 | state | lab state before the test, try 6: fail |
| 32.244 | state | lab state before the test, try 7: fail |
| 37.486 | state | lab state before the test, try 8: fail |
| 42.744 | state | lab state before the test, try 9: fail |
| 48.000 | state | lab state before the test, try 10: fail |
| 53.254 | state | lab state before the test, try 11: fail |
| 58.498 | state | lab state before the test, try 12: fail |
| 63.748 | state | lab state before the test, try 13: fail |
| 69.001 | state | lab state before the test, try 14: fail |
| 74.257 | state | lab state before the test, try 15: fail |
| 79.511 | state | lab state before the test, try 16: fail |
| 84.768 | state | lab state before the test, try 17: fail |
| 90.018 | state | lab state before the test, try 18: fail |
| 95.272 | state | lab state before the test, try 19: fail |
| 100.515 | state | lab state before the test, try 20: fail |
| 105.766 | state | lab state before the test, try 21: fail |
| 111.022 | state | lab state before the test, try 22: fail |
| 116.275 | state | lab state before the test, try 23: fail |
| 120.000 | state | start deadline of 120 s passed |
| 120.000 | stopped | captures and streams stopped |
| 120.001 | run error | The lab state checks did not pass within the 120 s start deadline |
| 120.021 | dc1-core1 log | script,info networka site-power-loss end |
| 120.045 | dc1-core2 log | script,info networka site-power-loss end |
| 120.082 | dc1-dist1 log | script,info networka site-power-loss end |
| 120.104 | dc1-dist2 log | script,info networka site-power-loss end |
| 120.126 | dc1-firewall log | script,info networka site-power-loss end |
| 120.146 | dc2-core1 log | script,info networka site-power-loss end |
| 120.170 | dc2-core2 log | script,info networka site-power-loss end |
| 120.191 | dc2-dist1 log | script,info networka site-power-loss end |
| 120.215 | dc2-dist2 log | script,info networka site-power-loss end |
| 120.235 | dc2-firewall log | script,info networka site-power-loss end |
| 120.238 | switch log | marker 'networka site-power-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
