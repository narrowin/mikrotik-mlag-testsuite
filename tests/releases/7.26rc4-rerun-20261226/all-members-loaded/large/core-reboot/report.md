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
| Baseline | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Baseline | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 8.21949 to 8.42372 s | fail. 1 duplicated ping |
| Reboot dc1-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 8.21592 to 8.42128 s | fail |
| Reboot dc1-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc1-traffic:via-core1 → 198.18.40.1 | 5 s | 122 at one ping every 100 ms | 8.21605 to 8.42488 s | fail |
| Reboot dc1-core1 | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-core1 | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1 reboot recovery | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 7.38525 to 7.58868 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 122 at one ping every 100 ms | 7.38779 to 7.5908 s | fail |
| Reboot dc2-core1 | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 20 at one ping every 100 ms | 1.97601 to 2.1878 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.1 | 5 s | 19 at one ping every 100 ms | 1.871 to 2.07889 s | pass |
| Reboot dc2-core1 | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 19 at one ping every 100 ms | 1.87202 to 2.08101 s | fail |
| Reboot dc2-core1 | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc2-core1 | dc2-traffic:via-core1 → 198.18.40.3 | 5 s | 127 at one ping every 100 ms | 7.907 to 8.11193 s | fail |
| dc2 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc2 reboot recovery | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-dist1 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-dist1 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-core1 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-core1 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-dist1 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-dist1 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:via-core1 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:via-core1 → 198.18.40.3 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of dc1-core1

Reboot dc1-core1 · pass

- Uptime before dispatch was 85 s. The switch reported 6 s at +9.42353 s.
- Full lab state was pass at +19.152 s, against a 60 s limit.

## Reboot of dc2-core1

Reboot dc2-core1 · pass

- Uptime before dispatch was 214 s. The switch reported 6 s at +9.40605 s.
- Full lab state was pass at +19.1843 s, against a 60 s limit.

## Path check · Baseline

**pass**
- dc1-traffic-to-dc1-service requests at dc1-traffic:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-dc1-service requests at dc1-service:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-traffic:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-service:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-traffic:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-service:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-traffic:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-service:eth2 · 38 of 38 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci requests at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc1-to-dc2-over-dci replies at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci requests at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-traffic:eth1 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc1-core1:eth3 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-dist1:eth2 · 40 of 40 delivered pings.
- dc2-to-dc1-over-dci replies at dc2-traffic:eth1 · 40 of 40 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-dist2:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-dist2:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-traffic:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-dist2:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp requests at dc1-core2:eth3 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp requests at dc1-core2:eth4 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-traffic:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-dist2:eth2 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc1-core2:eth3 · 40 of 40 delivered pings.
- dc2-traffic-to-vrrp replies at dc1-core2:eth4 · 40 of 40 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-service:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-service:eth1 · 38 of 38 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-traffic:eth1 · 38 of 38 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-service:eth1 · 38 of 38 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-traffic:eth1 · 38 of 38 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-service:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-dist1:eth2 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-core1:eth4 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-dist1:eth2 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-core1:eth4 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-traffic:eth1 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-dist1:eth2 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-core1:eth4 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-traffic:eth1 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-dist1:eth2 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-core1:eth4 · 38 of 38 delivered pings.

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 452 frames (224 from 52:54:00:0a:cf:01, 228 from 52:54:00:2c:52:01), most in 10 s: 138, from 54.1975 s (Reboot dc2-core1), most in 1 s: 74 · pass.
- dc1-core2:eth1 · 452 frames (224 from 52:54:00:0a:cf:01, 228 from 52:54:00:2c:52:01), most in 10 s: 138, from 54.1975 s (Reboot dc2-core1), most in 1 s: 74 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 398 frames (199 from 52:54:00:38:9d:01, 199 from 52:54:00:fb:ff:01), most in 10 s: 56, from 47.4955 s (Reboot dc2-core1), most in 1 s: 12 · pass.
- dc1-dist2:eth1 · 398 frames (199 from 52:54:00:38:9d:01, 199 from 52:54:00:fb:ff:01), most in 10 s: 56, from 47.4955 s (Reboot dc2-core1), most in 1 s: 12 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 366 frames (185 from 52:54:00:f9:51:01, 181 from 52:54:00:fd:7e:01), most in 10 s: 72, from 61.6494 s (Reboot dc2-core1), most in 1 s: 36 · pass.
- dc2-core2:eth1 · 366 frames (185 from 52:54:00:f9:51:01, 181 from 52:54:00:fd:7e:01), most in 10 s: 72, from 61.6494 s (Reboot dc2-core1), most in 1 s: 36 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 402 frames (201 from 52:54:00:68:b2:01, 201 from 52:54:00:6e:dc:01), most in 10 s: 56, from 47.3307 s (Reboot dc2-core1), most in 1 s: 14 · pass.
- dc2-dist2:eth1 · 402 frames (201 from 52:54:00:68:b2:01, 201 from 52:54:00:6e:dc:01), most in 10 s: 56, from 47.3307 s (Reboot dc2-core1), most in 1 s: 14 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.813213 to 87.0686 s, dc1-core2 -0.778216 to 87.1052 s, dc1-dist1 -0.728962 to 87.1381 s, dc1-dist2 -0.695539 to 87.1782 s, dc1-firewall -0.663707 to 87.221 s, dc2-core1 -0.632023 to 87.2578 s, dc2-core2 -0.58624 to 87.2904 s, dc2-dist1 -0.544286 to 87.3188 s, dc2-dist2 -0.509002 to 87.3552 s, dc2-firewall -0.485485 to 87.388 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.786 | test | core-reboot started in lab large-mlag |
| -0.839 | state | lab state before the test, try 1: pass |
| -0.813 | dc1-core1 log | script,info networka core-reboot start |
| -0.778 | dc1-core2 log | script,info networka core-reboot start |
| -0.729 | dc1-dist1 log | script,info networka core-reboot start |
| -0.696 | dc1-dist2 log | script,info networka core-reboot start |
| -0.664 | dc1-firewall log | script,info networka core-reboot start |
| -0.632 | dc2-core1 log | script,info networka core-reboot start |
| -0.586 | dc2-core2 log | script,info networka core-reboot start |
| -0.544 | dc2-dist1 log | script,info networka core-reboot start |
| -0.509 | dc2-dist2 log | script,info networka core-reboot start |
| -0.485 | dc2-firewall log | script,info networka core-reboot start |
| -0.481 | switch log | marker 'networka core-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.205 | state | check before the steps: pass |
| -0.205 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.205 | state | Every switch runs with spanning tree off. pass |
| -0.205 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.205 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.205 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.205 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.139 | capture | started at dc1-core1:eth1 |
| -0.139 | capture | started at dc1-core1:eth3 |
| -0.138 | capture | started at dc1-core1:eth4 |
| -0.138 | capture | started at dc1-core2:eth1 |
| -0.138 | capture | started at dc1-core2:eth3 |
| -0.137 | capture | started at dc1-core2:eth4 |
| -0.137 | capture | started at dc1-dist1:eth1 |
| -0.137 | capture | started at dc1-dist1:eth2 |
| -0.137 | capture | started at dc1-dist2:eth1 |
| -0.137 | capture | started at dc1-dist2:eth2 |
| -0.137 | capture | started at dc1-service:bond0 |
| -0.137 | capture | started at dc1-service:eth1 |
| -0.136 | capture | started at dc1-service:eth2 |
| -0.136 | capture | started at dc1-traffic:bond0 |
| -0.136 | capture | started at dc1-traffic:eth1 |
| -0.136 | capture | started at dc1-traffic:eth2 |
| -0.136 | capture | started at dc1-traffic:via-core1 |
| -0.136 | capture | started at dc1-traffic:via-dist1 |
| -0.136 | capture | started at dc1-traffic:vlan390 |
| -0.136 | capture | started at dc2-core1:eth1 |
| -0.135 | capture | started at dc2-core1:eth4 |
| -0.135 | capture | started at dc2-core2:eth1 |
| -0.133 | capture | started at dc2-core2:eth4 |
| -0.132 | capture | started at dc2-dist1:eth1 |
| -0.132 | capture | started at dc2-dist1:eth2 |
| -0.132 | capture | started at dc2-dist2:eth1 |
| -0.132 | capture | started at dc2-dist2:eth2 |
| -0.132 | capture | started at dc2-service:bond0 |
| -0.132 | capture | started at dc2-service:eth1 |
| -0.132 | capture | started at dc2-service:eth2 |
| -0.132 | capture | started at dc2-traffic:bond0 |
| -0.132 | capture | started at dc2-traffic:eth1 |
| -0.132 | capture | started at dc2-traffic:eth2 |
| -0.081 | capture | started at dc2-traffic:via-core1 |
| -0.081 | capture | started at dc2-traffic:via-dist1 |
| -0.081 | capture | started at dc2-traffic:vlan390 |
| -0.027 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.023 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.020 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.016 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.015 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.014 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| -0.009 | dc1-traffic-via-dist1-to-dc1-service | started from dc1-traffic:via-dist1 to dc1-service:bond0 at 10.110.0.17 |
| -0.005 | dc2-traffic-via-dist1-to-dc2-service | started from dc2-traffic:via-dist1 to dc2-service:bond0 at 10.120.0.27 |
| -0.005 | dc1-traffic-via-core1-to-vrrp | started from dc1-traffic:via-core1 to 198.18.40.1 |
| -0.004 | dc2-traffic-to-dc2-firewall | started from dc2-traffic:vlan390 to 198.18.40.3 |
| -0.002 | dc2-traffic-via-core1-to-dc2-firewall | started from dc2-traffic:via-core1 to 198.18.40.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 5.006 | quiet window | clean |
| 5.006 | step | Baseline |
| 9.006 | step | Reboot dc1-core1 |
| 9.142 | reboot | dispatching the reboot to dc1-core1 |
| 9.180 | dc1-core2 log | bridge,warning "bridge" peer rebooted |
| 9.180 | dc1-core2 log | bridge,warning "bridge" peer link down |
| 9.183 | dc1-core1 log | bridge,warning "bridge" peer disconnected |
| 9.183 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 9.185 | reboot | dc1-core1 command returned: accepted |
| 9.319 | dc1-traffic-via-core1-to-vrrp | 80 pings lost at one ping every 100 ms, traffic stopped for 8.216 to 8.425 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 0 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 48 of 80, dc1-dist2:eth2 0 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 80 of 80, dc1-traffic:eth2 0 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 0 of 80, dc2-dist2:eth2 0 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 0 of 80, dc2-traffic:eth2 0 of 80; lost replies seen at dc1-core1:eth3 0 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 0 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 0 of 80, dc1-dist2:eth2 0 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 0 of 80, dc1-traffic:eth2 0 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 0 of 80, dc2-dist2:eth2 0 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 0 of 80, dc2-traffic:eth2 0 of 80 |
| 9.323 | dc1-to-dc2-over-dci | 80 pings lost at one ping every 100 ms, traffic stopped for 8.219 to 8.424 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 0 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 48 of 80, dc1-dist2:eth2 0 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 80 of 80, dc1-traffic:eth2 0 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 0 of 80, dc2-dist2:eth2 0 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 0 of 80, dc2-traffic:eth2 0 of 80 |
| 9.335 | dc2-to-dc1-over-dci | 80 pings lost at one ping every 100 ms, traffic stopped for 8.216 to 8.421 s, request absent at destination; lost requests seen at dc1-core1:eth3 48 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 0 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 0 of 80, dc1-dist2:eth2 0 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 0 of 80, dc1-traffic:eth2 0 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 80 of 80, dc2-dist2:eth2 0 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 80 of 80, dc2-traffic:eth2 0 of 80 |
| 19.864 | dc2-to-dc1-over-dci | 42 pings lost at one ping every 100 ms, traffic stopped for 4.263 to 4.469 s, request absent at destination; lost requests seen at dc1-core1:eth3 42 of 42, dc1-core1:eth4 0 of 42, dc1-core2:eth3 0 of 42, dc1-core2:eth4 0 of 42, dc1-dist1:eth2 0 of 42, dc1-dist2:eth2 0 of 42, dc1-service:eth1 0 of 42, dc1-service:eth2 0 of 42, dc1-traffic:eth1 0 of 42, dc1-traffic:eth2 0 of 42, dc2-core1:eth4 0 of 42, dc2-core2:eth4 0 of 42, dc2-dist1:eth2 42 of 42, dc2-dist2:eth2 0 of 42, dc2-service:eth1 0 of 42, dc2-service:eth2 0 of 42, dc2-traffic:eth1 42 of 42, dc2-traffic:eth2 0 of 42 |
| 19.950 | dc1-traffic-via-core1-to-vrrp | 42 pings lost at one ping every 100 ms, traffic stopped for 4.266 to 4.47 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 42, dc1-core1:eth4 0 of 42, dc1-core2:eth3 0 of 42, dc1-core2:eth4 0 of 42, dc1-dist1:eth2 42 of 42, dc1-dist2:eth2 0 of 42, dc1-service:eth1 0 of 42, dc1-service:eth2 0 of 42, dc1-traffic:eth1 42 of 42, dc1-traffic:eth2 0 of 42, dc2-core1:eth4 0 of 42, dc2-core2:eth4 0 of 42, dc2-dist1:eth2 0 of 42, dc2-dist2:eth2 0 of 42, dc2-service:eth1 0 of 42, dc2-service:eth2 0 of 42, dc2-traffic:eth1 0 of 42, dc2-traffic:eth2 0 of 42; lost replies seen at dc1-core1:eth3 0 of 42, dc1-core1:eth4 0 of 42, dc1-core2:eth3 0 of 42, dc1-core2:eth4 0 of 42, dc1-dist1:eth2 0 of 42, dc1-dist2:eth2 0 of 42, dc1-service:eth1 0 of 42, dc1-service:eth2 0 of 42, dc1-traffic:eth1 0 of 42, dc1-traffic:eth2 0 of 42, dc2-core1:eth4 0 of 42, dc2-core2:eth4 0 of 42, dc2-dist1:eth2 0 of 42, dc2-dist2:eth2 0 of 42, dc2-service:eth1 0 of 42, dc2-service:eth2 0 of 42, dc2-traffic:eth1 0 of 42, dc2-traffic:eth2 0 of 42 |
| 19.955 | dc1-to-dc2-over-dci | 41 pings lost at one ping every 100 ms, traffic stopped for 4.165 to 4.368 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 41, dc1-core1:eth4 0 of 41, dc1-core2:eth3 0 of 41, dc1-core2:eth4 0 of 41, dc1-dist1:eth2 41 of 41, dc1-dist2:eth2 0 of 41, dc1-service:eth1 0 of 41, dc1-service:eth2 0 of 41, dc1-traffic:eth1 41 of 41, dc1-traffic:eth2 0 of 41, dc2-core1:eth4 0 of 41, dc2-core2:eth4 0 of 41, dc2-dist1:eth2 0 of 41, dc2-dist2:eth2 0 of 41, dc2-service:eth1 0 of 41, dc2-service:eth2 0 of 41, dc2-traffic:eth1 0 of 41, dc2-traffic:eth2 0 of 41 |
| 20.923 | recovery | full lab state after reboot of dc1-core1: fail |
| 22.565 | dc1-core1 log | bridge,warning "bridge" peer link down |
| 24.193 | dc1-core1 log | interface,info dist link down |
| 24.196 | dc1-core1 log | interface,info dist link up |
| 24.203 | dc1-core1 log | interface,info firewall link down |
| 24.205 | dc1-core1 log | interface,info firewall link up |
| 24.213 | dc1-core1 log | interface,info dci link down |
| 24.217 | dc1-core1 log | interface,info dci link up |
| 28.294 | recovery | full lab state after reboot of dc1-core1: pass |
| 44.294 | step | dc1 reboot recovery |
| 47.294 | step | Reboot dc2-core1 |
| 47.429 | reboot | dispatching the reboot to dc2-core1 |
| 47.467 | dc2-core2 log | bridge,warning "bridge" peer rebooted |
| 47.467 | dc2-core2 log | bridge,warning "bridge" peer link down |
| 47.470 | dc2-core1 log | bridge,warning "bridge" peer disconnected |
| 47.470 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 47.472 | reboot | dc2-core1 command returned: accepted |
| 47.652 | dc2-to-dc1-over-dci | 72 pings lost at one ping every 100 ms, traffic stopped for 7.388 to 7.591 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 72, dc1-core1:eth4 0 of 72, dc1-core2:eth3 0 of 72, dc1-core2:eth4 0 of 72, dc1-dist1:eth2 0 of 72, dc1-dist2:eth2 0 of 72, dc1-service:eth1 0 of 72, dc1-service:eth2 0 of 72, dc1-traffic:eth1 0 of 72, dc1-traffic:eth2 0 of 72, dc2-core1:eth4 0 of 72, dc2-core2:eth4 0 of 72, dc2-dist1:eth2 40 of 72, dc2-dist2:eth2 0 of 72, dc2-service:eth1 0 of 72, dc2-service:eth2 0 of 72, dc2-traffic:eth1 72 of 72, dc2-traffic:eth2 0 of 72 |
| 47.655 | dc1-to-dc2-over-dci | 72 pings lost at one ping every 100 ms, traffic stopped for 7.385 to 7.589 s, request absent at destination; lost requests seen at dc1-core1:eth3 40 of 72, dc1-core1:eth4 0 of 72, dc1-core2:eth3 0 of 72, dc1-core2:eth4 0 of 72, dc1-dist1:eth2 72 of 72, dc1-dist2:eth2 0 of 72, dc1-service:eth1 0 of 72, dc1-service:eth2 0 of 72, dc1-traffic:eth1 72 of 72, dc1-traffic:eth2 0 of 72, dc2-core1:eth4 0 of 72, dc2-core2:eth4 0 of 72, dc2-dist1:eth2 0 of 72, dc2-dist2:eth2 0 of 72, dc2-service:eth1 0 of 72, dc2-service:eth2 0 of 72, dc2-traffic:eth1 0 of 72, dc2-traffic:eth2 0 of 72 |
| 47.676 | dc2-traffic-via-core1-to-dc2-firewall | 77 pings lost at one ping every 100 ms, traffic stopped for 7.907 to 8.112 s, reply absent at source; lost requests seen at dc1-core1:eth3 5 of 77, dc1-core1:eth4 0 of 77, dc1-core2:eth3 0 of 77, dc1-core2:eth4 0 of 77, dc1-dist1:eth2 0 of 77, dc1-dist2:eth2 0 of 77, dc1-service:eth1 0 of 77, dc1-service:eth2 0 of 77, dc1-traffic:eth1 0 of 77, dc1-traffic:eth2 0 of 77, dc2-core1:eth4 5 of 77, dc2-core2:eth4 0 of 77, dc2-dist1:eth2 45 of 77, dc2-dist2:eth2 0 of 77, dc2-service:eth1 0 of 77, dc2-service:eth2 0 of 77, dc2-traffic:eth1 77 of 77, dc2-traffic:eth2 0 of 77; lost replies seen at dc1-core1:eth3 0 of 77, dc1-core1:eth4 0 of 77, dc1-core2:eth3 0 of 77, dc1-core2:eth4 0 of 77, dc1-dist1:eth2 0 of 77, dc1-dist2:eth2 0 of 77, dc1-service:eth1 0 of 77, dc1-service:eth2 0 of 77, dc1-traffic:eth1 0 of 77, dc1-traffic:eth2 0 of 77, dc2-core1:eth4 0 of 77, dc2-core2:eth4 0 of 77, dc2-dist1:eth2 0 of 77, dc2-dist2:eth2 0 of 77, dc2-service:eth1 0 of 77, dc2-service:eth2 0 of 77, dc2-traffic:eth1 0 of 77, dc2-traffic:eth2 0 of 77 |
| 56.159 | dc1-traffic-to-vrrp | 20 pings lost at one ping every 100 ms, traffic stopped for 1.976 to 2.188 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 20, dc1-core1:eth4 0 of 20, dc1-core2:eth3 20 of 20, dc1-core2:eth4 0 of 20, dc1-dist1:eth2 0 of 20, dc1-dist2:eth2 20 of 20, dc1-service:eth1 0 of 20, dc1-service:eth2 0 of 20, dc1-traffic:eth1 0 of 20, dc1-traffic:eth2 20 of 20, dc2-core1:eth4 0 of 20, dc2-core2:eth4 0 of 20, dc2-dist1:eth2 0 of 20, dc2-dist2:eth2 0 of 20, dc2-service:eth1 0 of 20, dc2-service:eth2 0 of 20, dc2-traffic:eth1 0 of 20, dc2-traffic:eth2 0 of 20; lost replies seen at dc1-core1:eth3 0 of 20, dc1-core1:eth4 0 of 20, dc1-core2:eth3 0 of 20, dc1-core2:eth4 0 of 20, dc1-dist1:eth2 0 of 20, dc1-dist2:eth2 0 of 20, dc1-service:eth1 0 of 20, dc1-service:eth2 0 of 20, dc1-traffic:eth1 0 of 20, dc1-traffic:eth2 0 of 20, dc2-core1:eth4 0 of 20, dc2-core2:eth4 0 of 20, dc2-dist1:eth2 0 of 20, dc2-dist2:eth2 0 of 20, dc2-service:eth1 0 of 20, dc2-service:eth2 0 of 20, dc2-traffic:eth1 0 of 20, dc2-traffic:eth2 0 of 20 |
| 56.175 | dc1-traffic-via-core1-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.872 to 2.081 s, reply absent at source; lost requests seen at dc1-core1:eth3 19 of 19, dc1-core1:eth4 0 of 19, dc1-core2:eth3 12 of 19, dc1-core2:eth4 0 of 19, dc1-dist1:eth2 19 of 19, dc1-dist2:eth2 0 of 19, dc1-service:eth1 0 of 19, dc1-service:eth2 0 of 19, dc1-traffic:eth1 19 of 19, dc1-traffic:eth2 0 of 19, dc2-core1:eth4 12 of 19, dc2-core2:eth4 0 of 19, dc2-dist1:eth2 12 of 19, dc2-dist2:eth2 0 of 19, dc2-service:eth1 0 of 19, dc2-service:eth2 0 of 19, dc2-traffic:eth1 0 of 19, dc2-traffic:eth2 0 of 19; lost replies seen at dc1-core1:eth3 0 of 19, dc1-core1:eth4 0 of 19, dc1-core2:eth3 0 of 19, dc1-core2:eth4 0 of 19, dc1-dist1:eth2 0 of 19, dc1-dist2:eth2 0 of 19, dc1-service:eth1 0 of 19, dc1-service:eth2 0 of 19, dc1-traffic:eth1 0 of 19, dc1-traffic:eth2 0 of 19, dc2-core1:eth4 0 of 19, dc2-core2:eth4 0 of 19, dc2-dist1:eth2 0 of 19, dc2-dist2:eth2 0 of 19, dc2-service:eth1 0 of 19, dc2-service:eth2 0 of 19, dc2-traffic:eth1 0 of 19, dc2-traffic:eth2 0 of 19 |
| 56.216 | dc2-traffic-to-vrrp | 19 pings lost at one ping every 100 ms, traffic stopped for 1.871 to 2.079 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 19, dc1-core1:eth4 0 of 19, dc1-core2:eth3 19 of 19, dc1-core2:eth4 0 of 19, dc1-dist1:eth2 0 of 19, dc1-dist2:eth2 0 of 19, dc1-service:eth1 0 of 19, dc1-service:eth2 0 of 19, dc1-traffic:eth1 0 of 19, dc1-traffic:eth2 0 of 19, dc2-core1:eth4 0 of 19, dc2-core2:eth4 0 of 19, dc2-dist1:eth2 0 of 19, dc2-dist2:eth2 19 of 19, dc2-service:eth1 0 of 19, dc2-service:eth2 0 of 19, dc2-traffic:eth1 0 of 19, dc2-traffic:eth2 19 of 19; lost replies seen at dc1-core1:eth3 0 of 19, dc1-core1:eth4 0 of 19, dc1-core2:eth3 0 of 19, dc1-core2:eth4 0 of 19, dc1-dist1:eth2 0 of 19, dc1-dist2:eth2 0 of 19, dc1-service:eth1 0 of 19, dc1-service:eth2 0 of 19, dc1-traffic:eth1 0 of 19, dc1-traffic:eth2 0 of 19, dc2-core1:eth4 0 of 19, dc2-core2:eth4 0 of 19, dc2-dist1:eth2 0 of 19, dc2-dist2:eth2 0 of 19, dc2-service:eth1 0 of 19, dc2-service:eth2 0 of 19, dc2-traffic:eth1 0 of 19, dc2-traffic:eth2 0 of 19 |
| 57.355 | dc1-to-dc2-over-dci | 50 pings lost at one ping every 100 ms, traffic stopped for 5.1 to 5.305 s, request absent at destination; lost requests seen at dc1-core1:eth3 50 of 50, dc1-core1:eth4 0 of 50, dc1-core2:eth3 0 of 50, dc1-core2:eth4 0 of 50, dc1-dist1:eth2 50 of 50, dc1-dist2:eth2 0 of 50, dc1-service:eth1 0 of 50, dc1-service:eth2 0 of 50, dc1-traffic:eth1 50 of 50, dc1-traffic:eth2 0 of 50, dc2-core1:eth4 0 of 50, dc2-core2:eth4 0 of 50, dc2-dist1:eth2 0 of 50, dc2-dist2:eth2 0 of 50, dc2-service:eth1 0 of 50, dc2-service:eth2 0 of 50, dc2-traffic:eth1 0 of 50, dc2-traffic:eth2 0 of 50 |
| 57.356 | dc2-to-dc1-over-dci | 50 pings lost at one ping every 100 ms, traffic stopped for 5.099 to 5.305 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 50, dc1-core1:eth4 0 of 50, dc1-core2:eth3 0 of 50, dc1-core2:eth4 0 of 50, dc1-dist1:eth2 0 of 50, dc1-dist2:eth2 0 of 50, dc1-service:eth1 0 of 50, dc1-service:eth2 0 of 50, dc1-traffic:eth1 0 of 50, dc1-traffic:eth2 0 of 50, dc2-core1:eth4 0 of 50, dc2-core2:eth4 0 of 50, dc2-dist1:eth2 50 of 50, dc2-dist2:eth2 0 of 50, dc2-service:eth1 0 of 50, dc2-service:eth2 0 of 50, dc2-traffic:eth1 50 of 50, dc2-traffic:eth2 0 of 50 |
| 57.399 | dc2-traffic-via-core1-to-dc2-firewall | 50 pings lost at one ping every 100 ms, traffic stopped for 5.096 to 5.3 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 50, dc1-core1:eth4 0 of 50, dc1-core2:eth3 0 of 50, dc1-core2:eth4 0 of 50, dc1-dist1:eth2 0 of 50, dc1-dist2:eth2 0 of 50, dc1-service:eth1 0 of 50, dc1-service:eth2 0 of 50, dc1-traffic:eth1 0 of 50, dc1-traffic:eth2 0 of 50, dc2-core1:eth4 0 of 50, dc2-core2:eth4 0 of 50, dc2-dist1:eth2 50 of 50, dc2-dist2:eth2 0 of 50, dc2-service:eth1 0 of 50, dc2-service:eth2 0 of 50, dc2-traffic:eth1 50 of 50, dc2-traffic:eth2 0 of 50; lost replies seen at dc1-core1:eth3 0 of 50, dc1-core1:eth4 0 of 50, dc1-core2:eth3 0 of 50, dc1-core2:eth4 0 of 50, dc1-dist1:eth2 0 of 50, dc1-dist2:eth2 0 of 50, dc1-service:eth1 0 of 50, dc1-service:eth2 0 of 50, dc1-traffic:eth1 0 of 50, dc1-traffic:eth2 0 of 50, dc2-core1:eth4 0 of 50, dc2-core2:eth4 0 of 50, dc2-dist1:eth2 0 of 50, dc2-dist2:eth2 0 of 50, dc2-service:eth1 0 of 50, dc2-service:eth2 0 of 50, dc2-traffic:eth1 0 of 50, dc2-traffic:eth2 0 of 50 |
| 59.214 | recovery | full lab state after reboot of dc2-core1: fail |
| 60.644 | dc2-core1 log | bridge,warning "bridge" peer link down |
| 62.487 | dc2-core1 log | interface,info dist link down |
| 62.490 | dc2-core1 log | interface,info dist link up |
| 62.519 | dc2-core1 log | interface,info firewall link down |
| 62.521 | dc2-core1 log | interface,info firewall link up |
| 62.531 | dc2-core1 log | interface,info dci link down |
| 62.532 | dc2-core1 log | interface,info dci link up |
| 66.613 | recovery | full lab state after reboot of dc2-core1: pass |
| 82.614 | step | dc2 reboot recovery |
| 85.614 | steps | last step ended |
| 86.520 | state | check after the steps: pass |
| 86.520 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 86.520 | state | Every switch runs with spanning tree off. pass |
| 86.520 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 86.520 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 86.520 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 86.520 | state | Both cables of every host are eligible in its LACP bond. pass |
| 86.521 | streams | measurement ended; captures wait for final replies |
| 87.041 | stopped | captures and streams stopped |
| 87.069 | dc1-core1 log | script,info networka core-reboot end |
| 87.105 | dc1-core2 log | script,info networka core-reboot end |
| 87.138 | dc1-dist1 log | script,info networka core-reboot end |
| 87.178 | dc1-dist2 log | script,info networka core-reboot end |
| 87.221 | dc1-firewall log | script,info networka core-reboot end |
| 87.258 | dc2-core1 log | script,info networka core-reboot end |
| 87.290 | dc2-core2 log | script,info networka core-reboot end |
| 87.319 | dc2-dist1 log | script,info networka core-reboot end |
| 87.355 | dc2-dist2 log | script,info networka core-reboot end |
| 87.388 | dc2-firewall log | script,info networka core-reboot end |
| 87.389 | switch log | marker 'networka core-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
