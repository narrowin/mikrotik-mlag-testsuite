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
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 62 at one ping every 100 ms | 6.24103 to 6.44567 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 61 at one ping every 100 ms | 6.13718 to 6.34151 s | fail |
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
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 61 at one ping every 100 ms | 6.13908 to 6.34342 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 61 at one ping every 100 ms | 6.13502 to 6.33921 s | fail |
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

- Uptime before dispatch was 160 s. The switch reported 5 s at +8.34278 s.
- Full lab state was pass at +18.0662 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 151 s. The switch reported 5 s at +8.36078 s.
- Full lab state was pass at +18.1127 s, against a 60 s limit.

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 398 frames (207 from 52:54:00:c7:f5:01, 191 from 52:54:00:dd:4a:01), most in 10 s: 75, from 15.2901 s (Reboot dc1-core1), most in 1 s: 39 · pass.
- dc1-core2:eth1 · 398 frames (207 from 52:54:00:c7:f5:01, 191 from 52:54:00:dd:4a:01), most in 10 s: 75, from 15.29 s (Reboot dc1-core1), most in 1 s: 39 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 392 frames (196 from 52:54:00:94:ed:01, 196 from 52:54:00:fa:74:01), most in 10 s: 52, from 3.98527 s (quiet window), most in 1 s: 12 · pass.
- dc1-dist2:eth1 · 392 frames (196 from 52:54:00:94:ed:01, 196 from 52:54:00:fa:74:01), most in 10 s: 52, from 3.98526 s (quiet window), most in 1 s: 12 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 398 frames (206 from 52:54:00:59:f4:01, 192 from 52:54:00:9c:7e:01), most in 10 s: 75, from 52.5484 s (Reboot dc2-core1), most in 1 s: 39 · pass.
- dc2-core2:eth1 · 398 frames (206 from 52:54:00:59:f4:01, 192 from 52:54:00:9c:7e:01), most in 10 s: 75, from 52.5484 s (Reboot dc2-core1), most in 1 s: 39 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 384 frames (192 from 52:54:00:3c:c8:01, 192 from 52:54:00:d7:9d:01), most in 10 s: 56, from 1.46165 s (quiet window), most in 1 s: 10 · pass.
- dc2-dist2:eth1 · 384 frames (192 from 52:54:00:3c:c8:01, 192 from 52:54:00:d7:9d:01), most in 10 s: 56, from 1.46166 s (quiet window), most in 1 s: 10 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.744695 to 84.1478 s, dc1-core2 -0.69918 to 84.1813 s, dc1-dist1 -0.652928 to 84.209 s, dc1-dist2 -0.607825 to 84.2378 s, dc1-firewall -0.57307 to 84.2759 s, dc2-core1 -0.544122 to 84.3175 s, dc2-core2 -0.514895 to 84.3693 s, dc2-dist1 -0.478259 to 84.3977 s, dc2-dist2 -0.436991 to 84.4357 s, dc2-firewall -0.397261 to 84.4821 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.483 | test | core-reboot started in lab large-mlag |
| -0.778 | state | lab state before the test, try 1: pass |
| -0.745 | dc1-core1 log | script,info networka core-reboot start |
| -0.699 | dc1-core2 log | script,info networka core-reboot start |
| -0.653 | dc1-dist1 log | script,info networka core-reboot start |
| -0.608 | dc1-dist2 log | script,info networka core-reboot start |
| -0.573 | dc1-firewall log | script,info networka core-reboot start |
| -0.544 | dc2-core1 log | script,info networka core-reboot start |
| -0.515 | dc2-core2 log | script,info networka core-reboot start |
| -0.478 | dc2-dist1 log | script,info networka core-reboot start |
| -0.437 | dc2-dist2 log | script,info networka core-reboot start |
| -0.397 | dc2-firewall log | script,info networka core-reboot start |
| -0.393 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.136 | state | check before the steps: pass |
| -0.136 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.136 | state | Every switch runs with spanning tree off. pass |
| -0.136 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.136 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.136 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.136 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.117 | capture | started at dc1-core1:eth1 |
| -0.117 | capture | started at dc1-core2:eth1 |
| -0.117 | capture | started at dc1-dist1:eth1 |
| -0.117 | capture | started at dc1-dist2:eth1 |
| -0.117 | capture | started at dc1-service:bond0 |
| -0.117 | capture | started at dc1-traffic:bond0 |
| -0.117 | capture | started at dc1-traffic:vlan390 |
| -0.117 | capture | started at dc2-core1:eth1 |
| -0.117 | capture | started at dc2-dist1:eth1 |
| -0.117 | capture | started at dc2-dist2:eth1 |
| -0.066 | capture | started at dc2-core2:eth1 |
| -0.066 | capture | started at dc2-service:bond0 |
| -0.066 | capture | started at dc2-traffic:bond0 |
| -0.066 | capture | started at dc2-traffic:vlan390 |
| -0.012 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.007 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.004 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.003 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.003 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.302 | quiet window | clean |
| 4.302 | step | Baseline |
| 8.302 | step | Reboot dc1-core1 |
| 8.423 | reboot | dispatching the reboot to dc1-core1 |
| 8.466 | reboot | dc1-core1 command returned: accepted |
| 8.640 | dc1-to-dc2-over-dci | 61 pings lost at one ping every 100 ms, traffic stopped for 6.241 to 6.446 s, request absent at destination |
| 8.664 | dc2-to-dc1-over-dci | 60 pings lost at one ping every 100 ms, traffic stopped for 6.137 to 6.342 s, request absent at destination |
| 15.613 | dc1-core2 log | bridge,warning "bridge" peer disconnected |
| 15.615 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 16.628 | dc1-core1 log | interface,info lo link up |
| 16.629 | dc1-core1 log | interface,info mgmt link up |
| 16.629 | dc1-core1 log | interface,info dist link up |
| 16.629 | dc1-core1 log | interface,info firewall link up |
| 16.629 | dc1-core1 log | interface,info dci link up |
| 16.629 | dc1-core1 log | interface,info dist link down |
| 16.629 | dc1-core1 log | interface,info dist link up |
| 16.629 | dc1-core1 log | interface,info firewall link down |
| 16.629 | dc1-core1 log | interface,info firewall link up |
| 16.629 | dc1-core1 log | interface,info dci link down |
| 16.629 | dc1-core1 log | interface,info dci link up |
| 17.097 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.205 s, request absent at destination |
| 17.115 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.203 s, request absent at destination |
| 19.128 | recovery | full lab state after reboot of dc1-core1: fail |
| 26.489 | recovery | full lab state after reboot of dc1-core1: pass |
| 42.489 | step | dc1 reboot recovery |
| 45.490 | step | Reboot dc2-core1 |
| 45.597 | reboot | dispatching the reboot to dc2-core1 |
| 45.640 | reboot | dc2-core1 command returned: accepted |
| 45.742 | dc1-to-dc2-over-dci | 60 pings lost at one ping every 100 ms, traffic stopped for 6.139 to 6.343 s, request absent at destination |
| 45.778 | dc2-to-dc1-over-dci | 60 pings lost at one ping every 100 ms, traffic stopped for 6.135 to 6.339 s, request absent at destination |
| 52.712 | dc2-core2 log | bridge,warning "bridge" peer disconnected |
| 52.713 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 53.727 | dc2-core1 log | interface,info lo link up |
| 53.727 | dc2-core1 log | interface,info mgmt link up |
| 53.727 | dc2-core1 log | interface,info dist link up |
| 53.727 | dc2-core1 log | interface,info firewall link up |
| 53.727 | dc2-core1 log | interface,info dci link up |
| 53.727 | dc2-core1 log | interface,info dist link down |
| 53.727 | dc2-core1 log | interface,info dist link up |
| 53.727 | dc2-core1 log | interface,info firewall link down |
| 53.727 | dc2-core1 log | interface,info firewall link up |
| 53.727 | dc2-core1 log | interface,info dci link down |
| 53.727 | dc2-core1 log | interface,info dci link up |
| 54.295 | dc1-to-dc2-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.207 s, request absent at destination |
| 54.325 | dc2-to-dc1-over-dci | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 56.337 | recovery | full lab state after reboot of dc2-core1: fail |
| 63.709 | recovery | full lab state after reboot of dc2-core1: pass |
| 79.710 | step | dc2 reboot recovery |
| 82.710 | steps | last step ended |
| 83.603 | state | check after the steps: pass |
| 83.603 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 83.603 | state | Every switch runs with spanning tree off. pass |
| 83.603 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 83.603 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 83.603 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 83.603 | state | Both cables of every host are eligible in its LACP bond. pass |
| 83.603 | streams | measurement ended; captures wait for final replies |
| 84.116 | stopped | captures and streams stopped |
| 84.148 | dc1-core1 log | script,info networka core-reboot end |
| 84.181 | dc1-core2 log | script,info networka core-reboot end |
| 84.209 | dc1-dist1 log | script,info networka core-reboot end |
| 84.238 | dc1-dist2 log | script,info networka core-reboot end |
| 84.276 | dc1-firewall log | script,info networka core-reboot end |
| 84.318 | dc2-core1 log | script,info networka core-reboot end |
| 84.369 | dc2-core2 log | script,info networka core-reboot end |
| 84.398 | dc2-dist1 log | script,info networka core-reboot end |
| 84.436 | dc2-dist2 log | script,info networka core-reboot end |
| 84.482 | dc2-firewall log | script,info networka core-reboot end |
| 84.487 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
