# FAIL — distribution-reboot

Reboot dc1-dist1 in its MLAG primary role, then dc1-dist2 in its secondary role. The dc1 site stream and both DCI directions must recover through the surviving peer; dc2 must continue.

- Step Reboot dc1-dist1 is fail.
- Step dc1-dist1 reboot recovery is fail.
- Step Reboot dc1-dist2 is fail.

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
| Reboot dc1-dist1 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 123 at one ping every 100 ms | 8.21375 to 8.41902 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 121 at one ping every 100 ms | 8.21548 to 8.41983 s | fail |
| Reboot dc1-dist1 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 9 at one ping every 100 ms | 0.832035 to 1.04002 s | pass |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 10 at one ping every 100 ms | 0.939497 to 1.14372 s | fail |
| Reboot dc1-dist1 | dc1-traffic:via-dist1 → dc1-service:bond0 | 5 s | 63 at one ping every 100 ms | 3.84798 to 4.05861 s | pass |
| Reboot dc1-dist1 | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist1 | dc1-traffic:via-core1 → 198.18.40.1 | 5 s | 132 at one ping every 100 ms | 8.32001 to 8.52758 s | fail |
| Reboot dc1-dist1 | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 289 at one ping every 100 ms | 29.9517 to 30.161 s | fail |
| Reboot dc1-dist1 | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 288 at one ping every 100 ms | 29.848 to 30.055 s | fail |
| dc1-dist1 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist1 reboot recovery | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 289 at one ping every 100 ms | 29.9517 to 30.161 s | fail |
| dc1-dist1 reboot recovery | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 288 at one ping every 100 ms | 29.848 to 30.055 s | fail |
| Reboot dc1-dist2 | dc1-traffic:bond0 → dc1-service:bond0 | 5 s | 27 at one ping every 100 ms | 2.60102 to 2.80901 s | pass |
| Reboot dc1-dist2 | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 5 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:vlan390 → 198.18.40.1 | 5 s | 187 at one ping every 100 ms | 19.343 to 19.552 s | fail |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot dc1-dist2 | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 289 at one ping every 100 ms | 29.9517 to 30.161 s | fail |
| Reboot dc1-dist2 | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 288 at one ping every 100 ms | 29.848 to 30.055 s | fail |
| dc1-dist2 reboot recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-dist2 reboot recovery | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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

## Reboot of dc1-dist1

Reboot dc1-dist1 · pass

- Uptime before dispatch was 263 s. The switch reported 6 s at +9.42681 s.
- Full lab state was pass at +19.1557 s, against a 60 s limit.

## Reboot of dc1-dist2

Reboot dc1-dist2 · pass

- Uptime before dispatch was 302 s. The switch reported 15 s at +18.3493 s.
- Full lab state was pass at +28.0698 s, against a 60 s limit.

## Path check · Baseline

**pass**
- dc1-traffic-to-dc1-service requests at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-dc1-service requests at dc1-service:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-traffic:eth2 · 39 of 39 delivered pings.
- dc1-traffic-to-dc1-service replies at dc1-service:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service requests at dc2-service:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-dc2-service replies at dc2-service:eth2 · 39 of 39 delivered pings.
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
- dc1-traffic-to-vrrp requests at dc1-traffic:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-dist2:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-vrrp requests at dc1-core2:eth4 · 38 of 38 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-traffic:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-dist2:eth2 · 38 of 38 delivered pings.
- dc1-traffic-to-vrrp replies at dc1-core2:eth4 · 38 of 38 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc1-core2:eth3 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp requests at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-traffic:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc2-dist2:eth2 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc1-core2:eth3 · 39 of 39 delivered pings.
- dc2-traffic-to-vrrp replies at dc1-core2:eth4 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service requests at dc1-service:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-traffic:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-dist1-to-dc1-service replies at dc1-service:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service requests at dc2-service:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-dist1-to-dc2-service replies at dc2-service:eth1 · 39 of 39 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-dist1:eth2 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp requests at dc1-core1:eth4 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-traffic:eth1 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-dist1:eth2 · 38 of 38 delivered pings.
- dc1-traffic-via-core1-to-vrrp replies at dc1-core1:eth4 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-traffic:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-dist2:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall requests at dc2-core2:eth4 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-traffic:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-dist2:eth2 · 38 of 38 delivered pings.
- dc2-traffic-to-dc2-firewall replies at dc2-core2:eth4 · 38 of 38 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-dist1:eth2 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall requests at dc2-core1:eth4 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-traffic:eth1 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-dist1:eth2 · 39 of 39 delivered pings.
- dc2-traffic-via-core1-to-dc2-firewall replies at dc2-core1:eth4 · 39 of 39 delivered pings.

## Frame-rate check · dc1-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-core1:eth1 · 588 frames (294 from 52:54:00:0a:cf:01, 294 from 52:54:00:2c:52:01), most in 10 s: 184, from 10.2667 s (Reboot dc1-dist1), most in 1 s: 110 · pass.
- dc1-core2:eth1 · 588 frames (294 from 52:54:00:0a:cf:01, 294 from 52:54:00:2c:52:01), most in 10 s: 184, from 10.2667 s (Reboot dc1-dist1), most in 1 s: 110 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 390 frames (191 from 52:54:00:38:9d:01, 199 from 52:54:00:fb:ff:01), most in 10 s: 93, from 23.7143 s (Reboot dc1-dist1), most in 1 s: 57 · pass.
- dc1-dist2:eth1 · 390 frames (191 from 52:54:00:38:9d:01, 199 from 52:54:00:fb:ff:01), most in 10 s: 93, from 23.7143 s (Reboot dc1-dist1), most in 1 s: 57 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 482 frames (241 from 52:54:00:f9:51:01, 241 from 52:54:00:fd:7e:01), most in 10 s: 74, from 10.2671 s (Reboot dc1-dist1), most in 1 s: 34 · pass.
- dc2-core2:eth1 · 482 frames (241 from 52:54:00:f9:51:01, 241 from 52:54:00:fd:7e:01), most in 10 s: 74, from 10.2671 s (Reboot dc1-dist1), most in 1 s: 34 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 444 frames (222 from 52:54:00:68:b2:01, 222 from 52:54:00:6e:dc:01), most in 10 s: 58, from 10.2675 s (Reboot dc1-dist1), most in 1 s: 16 · pass.
- dc2-dist2:eth1 · 444 frames (222 from 52:54:00:68:b2:01, 222 from 52:54:00:6e:dc:01), most in 10 s: 58, from 10.2675 s (Reboot dc1-dist1), most in 1 s: 16 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.821919 to 96.0098 s, dc1-core2 -0.777629 to 96.0407 s, dc1-dist1 -0.747968 to 96.0866 s, dc1-dist2 -0.722832 to 96.1123 s, dc1-firewall -0.685568 to 96.1487 s, dc2-core1 -0.64825 to 96.1891 s, dc2-core2 -0.604068 to 96.2224 s, dc2-dist1 -0.566446 to 96.2595 s, dc2-dist2 -0.521662 to 96.2966 s, dc2-firewall -0.490892 to 96.3358 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.754 | test | distribution-reboot started in lab large-mlag |
| -0.848 | state | lab state before the test, try 1: pass |
| -0.822 | dc1-core1 log | script,info networka distribution-reboot start |
| -0.778 | dc1-core2 log | script,info networka distribution-reboot start |
| -0.748 | dc1-dist1 log | script,info networka distribution-reboot start |
| -0.723 | dc1-dist2 log | script,info networka distribution-reboot start |
| -0.686 | dc1-firewall log | script,info networka distribution-reboot start |
| -0.648 | dc2-core1 log | script,info networka distribution-reboot start |
| -0.604 | dc2-core2 log | script,info networka distribution-reboot start |
| -0.566 | dc2-dist1 log | script,info networka distribution-reboot start |
| -0.522 | dc2-dist2 log | script,info networka distribution-reboot start |
| -0.491 | dc2-firewall log | script,info networka distribution-reboot start |
| -0.483 | switch log | marker 'networka distribution-reboot start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.213 | state | check before the steps: pass |
| -0.213 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.213 | state | Every switch runs with spanning tree off. pass |
| -0.213 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.213 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.213 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.213 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.146 | capture | started at dc1-core1:eth1 |
| -0.145 | capture | started at dc1-core1:eth3 |
| -0.145 | capture | started at dc1-core1:eth4 |
| -0.145 | capture | started at dc1-core2:eth1 |
| -0.145 | capture | started at dc1-core2:eth3 |
| -0.145 | capture | started at dc1-core2:eth4 |
| -0.145 | capture | started at dc1-dist1:eth1 |
| -0.144 | capture | started at dc1-dist1:eth2 |
| -0.144 | capture | started at dc1-dist2:eth1 |
| -0.144 | capture | started at dc1-dist2:eth2 |
| -0.144 | capture | started at dc1-service:bond0 |
| -0.143 | capture | started at dc1-service:eth1 |
| -0.143 | capture | started at dc1-service:eth2 |
| -0.143 | capture | started at dc1-traffic:bond0 |
| -0.143 | capture | started at dc1-traffic:eth1 |
| -0.142 | capture | started at dc1-traffic:eth2 |
| -0.142 | capture | started at dc1-traffic:via-core1 |
| -0.142 | capture | started at dc1-traffic:via-dist1 |
| -0.141 | capture | started at dc1-traffic:vlan390 |
| -0.141 | capture | started at dc2-core1:eth1 |
| -0.141 | capture | started at dc2-core1:eth4 |
| -0.141 | capture | started at dc2-core2:eth1 |
| -0.141 | capture | started at dc2-core2:eth4 |
| -0.141 | capture | started at dc2-dist1:eth1 |
| -0.141 | capture | started at dc2-dist1:eth2 |
| -0.140 | capture | started at dc2-dist2:eth1 |
| -0.140 | capture | started at dc2-service:bond0 |
| -0.140 | capture | started at dc2-service:eth2 |
| -0.139 | capture | started at dc2-traffic:vlan390 |
| -0.089 | capture | started at dc2-dist2:eth2 |
| -0.088 | capture | started at dc2-service:eth1 |
| -0.088 | capture | started at dc2-traffic:bond0 |
| -0.088 | capture | started at dc2-traffic:eth1 |
| -0.088 | capture | started at dc2-traffic:eth2 |
| -0.088 | capture | started at dc2-traffic:via-core1 |
| -0.088 | capture | started at dc2-traffic:via-dist1 |
| -0.033 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.029 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.025 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.021 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.020 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.019 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| -0.014 | dc1-traffic-via-dist1-to-dc1-service | started from dc1-traffic:via-dist1 to dc1-service:bond0 at 10.110.0.17 |
| -0.009 | dc2-traffic-via-dist1-to-dc2-service | started from dc2-traffic:via-dist1 to dc2-service:bond0 at 10.120.0.27 |
| -0.008 | dc1-traffic-via-core1-to-vrrp | started from dc1-traffic:via-core1 to 198.18.40.1 |
| -0.006 | dc2-traffic-to-dc2-firewall | started from dc2-traffic:vlan390 to 198.18.40.3 |
| -0.004 | dc2-traffic-via-core1-to-dc2-firewall | started from dc2-traffic:via-core1 to 198.18.40.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 5.046 | quiet window | clean |
| 5.047 | step | Baseline |
| 9.047 | step | Reboot dc1-dist1 |
| 9.180 | reboot | dispatching the reboot to dc1-dist1 |
| 9.223 | dc1-dist2 log | bridge,warning "bridge" peer rebooted |
| 9.223 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 9.227 | reboot | dc1-dist1 command returned: accepted |
| 9.237 | dc1-dist1 log | bridge,warning "bridge" peer disconnected |
| 9.237 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 9.382 | dc1-traffic-via-core1-to-vrrp | 81 pings lost at one ping every 100 ms, traffic stopped for 8.32 to 8.528 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 81, dc1-core1:eth4 0 of 81, dc1-core2:eth3 0 of 81, dc1-core2:eth4 56 of 81, dc1-dist1:eth2 0 of 81, dc1-dist2:eth2 56 of 81, dc1-service:eth1 0 of 81, dc1-service:eth2 0 of 81, dc1-traffic:eth1 25 of 81, dc1-traffic:eth2 56 of 81, dc2-core1:eth4 0 of 81, dc2-core2:eth4 0 of 81, dc2-dist1:eth2 0 of 81, dc2-dist2:eth2 0 of 81, dc2-service:eth1 0 of 81, dc2-service:eth2 0 of 81, dc2-traffic:eth1 0 of 81, dc2-traffic:eth2 0 of 81; lost replies seen at dc1-core1:eth3 0 of 81, dc1-core1:eth4 56 of 81, dc1-core2:eth3 0 of 81, dc1-core2:eth4 0 of 81, dc1-dist1:eth2 25 of 81, dc1-dist2:eth2 0 of 81, dc1-service:eth1 0 of 81, dc1-service:eth2 0 of 81, dc1-traffic:eth1 0 of 81, dc1-traffic:eth2 0 of 81, dc2-core1:eth4 0 of 81, dc2-core2:eth4 0 of 81, dc2-dist1:eth2 0 of 81, dc2-dist2:eth2 0 of 81, dc2-service:eth1 0 of 81, dc2-service:eth2 0 of 81, dc2-traffic:eth1 0 of 81, dc2-traffic:eth2 0 of 81 |
| 9.423 | dc2-to-dc1-over-dci | 80 pings lost at one ping every 100 ms, traffic stopped for 8.215 to 8.42 s, request absent at destination; lost requests seen at dc1-core1:eth3 80 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 0 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 49 of 80, dc1-dist2:eth2 0 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 0 of 80, dc1-traffic:eth2 0 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 80 of 80, dc2-dist2:eth2 0 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 80 of 80, dc2-traffic:eth2 0 of 80 |
| 9.424 | dc1-to-dc2-over-dci | 80 pings lost at one ping every 100 ms, traffic stopped for 8.214 to 8.419 s, reply absent at source, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 55 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 0 of 80, dc1-dist2:eth2 55 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 25 of 80, dc1-traffic:eth2 55 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 0 of 80, dc2-dist2:eth2 55 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 0 of 80, dc2-traffic:eth2 55 of 80; lost replies seen at dc1-core1:eth3 55 of 80, dc1-core1:eth4 0 of 80, dc1-core2:eth3 0 of 80, dc1-core2:eth4 0 of 80, dc1-dist1:eth2 25 of 80, dc1-dist2:eth2 0 of 80, dc1-service:eth1 0 of 80, dc1-service:eth2 0 of 80, dc1-traffic:eth1 0 of 80, dc1-traffic:eth2 0 of 80, dc2-core1:eth4 0 of 80, dc2-core2:eth4 0 of 80, dc2-dist1:eth2 55 of 80, dc2-dist2:eth2 0 of 80, dc2-service:eth1 0 of 80, dc2-service:eth2 0 of 80, dc2-traffic:eth1 55 of 80, dc2-traffic:eth2 0 of 80 |
| 9.454 | dc1-traffic-via-dist1-to-dc1-service | 25 pings lost at one ping every 100 ms, traffic stopped for 2.497 to 2.705 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 25, dc1-core1:eth4 0 of 25, dc1-core2:eth3 0 of 25, dc1-core2:eth4 0 of 25, dc1-dist1:eth2 0 of 25, dc1-dist2:eth2 0 of 25, dc1-service:eth1 0 of 25, dc1-service:eth2 0 of 25, dc1-traffic:eth1 25 of 25, dc1-traffic:eth2 0 of 25, dc2-core1:eth4 0 of 25, dc2-core2:eth4 0 of 25, dc2-dist1:eth2 0 of 25, dc2-dist2:eth2 0 of 25, dc2-service:eth1 0 of 25, dc2-service:eth2 0 of 25, dc2-traffic:eth1 0 of 25, dc2-traffic:eth2 0 of 25 |
| 18.451 | dc2-traffic-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.939 to 1.144 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 10, dc1-core1:eth4 0 of 10, dc1-core2:eth3 10 of 10, dc1-core2:eth4 0 of 10, dc1-dist1:eth2 0 of 10, dc1-dist2:eth2 10 of 10, dc1-service:eth1 0 of 10, dc1-service:eth2 0 of 10, dc1-traffic:eth1 0 of 10, dc1-traffic:eth2 0 of 10, dc2-core1:eth4 0 of 10, dc2-core2:eth4 0 of 10, dc2-dist1:eth2 0 of 10, dc2-dist2:eth2 10 of 10, dc2-service:eth1 0 of 10, dc2-service:eth2 0 of 10, dc2-traffic:eth1 0 of 10, dc2-traffic:eth2 10 of 10; lost replies seen at dc1-core1:eth3 0 of 10, dc1-core1:eth4 0 of 10, dc1-core2:eth3 0 of 10, dc1-core2:eth4 0 of 10, dc1-dist1:eth2 0 of 10, dc1-dist2:eth2 0 of 10, dc1-service:eth1 0 of 10, dc1-service:eth2 0 of 10, dc1-traffic:eth1 0 of 10, dc1-traffic:eth2 0 of 10, dc2-core1:eth4 0 of 10, dc2-core2:eth4 0 of 10, dc2-dist1:eth2 0 of 10, dc2-dist2:eth2 0 of 10, dc2-service:eth1 0 of 10, dc2-service:eth2 0 of 10, dc2-traffic:eth1 0 of 10, dc2-traffic:eth2 0 of 10 |
| 18.511 | dc1-traffic-via-core1-to-vrrp | 10 pings lost at one ping every 100 ms, traffic stopped for 0.935 to 1.139 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 10, dc1-core1:eth4 0 of 10, dc1-core2:eth3 0 of 10, dc1-core2:eth4 0 of 10, dc1-dist1:eth2 0 of 10, dc1-dist2:eth2 10 of 10, dc1-service:eth1 0 of 10, dc1-service:eth2 0 of 10, dc1-traffic:eth1 0 of 10, dc1-traffic:eth2 10 of 10, dc2-core1:eth4 0 of 10, dc2-core2:eth4 0 of 10, dc2-dist1:eth2 0 of 10, dc2-dist2:eth2 0 of 10, dc2-service:eth1 0 of 10, dc2-service:eth2 0 of 10, dc2-traffic:eth1 0 of 10, dc2-traffic:eth2 0 of 10; lost replies seen at dc1-core1:eth3 0 of 10, dc1-core1:eth4 0 of 10, dc1-core2:eth3 0 of 10, dc1-core2:eth4 0 of 10, dc1-dist1:eth2 0 of 10, dc1-dist2:eth2 0 of 10, dc1-service:eth1 0 of 10, dc1-service:eth2 0 of 10, dc1-traffic:eth1 0 of 10, dc1-traffic:eth2 0 of 10, dc2-core1:eth4 0 of 10, dc2-core2:eth4 0 of 10, dc2-dist1:eth2 0 of 10, dc2-dist2:eth2 0 of 10, dc2-service:eth1 0 of 10, dc2-service:eth2 0 of 10, dc2-traffic:eth1 0 of 10, dc2-traffic:eth2 0 of 10 |
| 18.542 | dc1-traffic-to-vrrp | 9 pings lost at one ping every 100 ms, traffic stopped for 0.832 to 1.04 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 9, dc1-core1:eth4 0 of 9, dc1-core2:eth3 0 of 9, dc1-core2:eth4 0 of 9, dc1-dist1:eth2 0 of 9, dc1-dist2:eth2 9 of 9, dc1-service:eth1 0 of 9, dc1-service:eth2 0 of 9, dc1-traffic:eth1 0 of 9, dc1-traffic:eth2 9 of 9, dc2-core1:eth4 0 of 9, dc2-core2:eth4 0 of 9, dc2-dist1:eth2 0 of 9, dc2-dist2:eth2 0 of 9, dc2-service:eth1 0 of 9, dc2-service:eth2 0 of 9, dc2-traffic:eth1 0 of 9, dc2-traffic:eth2 0 of 9; lost replies seen at dc1-core1:eth3 0 of 9, dc1-core1:eth4 0 of 9, dc1-core2:eth3 0 of 9, dc1-core2:eth4 0 of 9, dc1-dist1:eth2 0 of 9, dc1-dist2:eth2 0 of 9, dc1-service:eth1 0 of 9, dc1-service:eth2 0 of 9, dc1-traffic:eth1 0 of 9, dc1-traffic:eth2 0 of 9, dc2-core1:eth4 0 of 9, dc2-core2:eth4 0 of 9, dc2-dist1:eth2 0 of 9, dc2-dist2:eth2 0 of 9, dc2-service:eth1 0 of 9, dc2-service:eth2 0 of 9, dc2-traffic:eth1 0 of 9, dc2-traffic:eth2 0 of 9 |
| 18.758 | dc2-traffic-to-dc2-firewall | 289 pings lost at one ping every 100 ms, traffic stopped for 29.952 to 30.161 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 289, dc1-core1:eth4 0 of 289, dc1-core2:eth3 289 of 289, dc1-core2:eth4 0 of 289, dc1-dist1:eth2 13 of 289, dc1-dist2:eth2 289 of 289, dc1-service:eth1 0 of 289, dc1-service:eth2 0 of 289, dc1-traffic:eth1 0 of 289, dc1-traffic:eth2 0 of 289, dc2-core1:eth4 0 of 289, dc2-core2:eth4 0 of 289, dc2-dist1:eth2 0 of 289, dc2-dist2:eth2 289 of 289, dc2-service:eth1 0 of 289, dc2-service:eth2 0 of 289, dc2-traffic:eth1 0 of 289, dc2-traffic:eth2 289 of 289; lost replies seen at dc1-core1:eth3 0 of 289, dc1-core1:eth4 0 of 289, dc1-core2:eth3 0 of 289, dc1-core2:eth4 0 of 289, dc1-dist1:eth2 0 of 289, dc1-dist2:eth2 0 of 289, dc1-service:eth1 0 of 289, dc1-service:eth2 0 of 289, dc1-traffic:eth1 0 of 289, dc1-traffic:eth2 0 of 289, dc2-core1:eth4 0 of 289, dc2-core2:eth4 0 of 289, dc2-dist1:eth2 0 of 289, dc2-dist2:eth2 0 of 289, dc2-service:eth1 0 of 289, dc2-service:eth2 0 of 289, dc2-traffic:eth1 0 of 289, dc2-traffic:eth2 0 of 289 |
| 18.822 | dc2-traffic-via-core1-to-dc2-firewall | 288 pings lost at one ping every 100 ms, traffic stopped for 29.848 to 30.055 s, reply absent at source; lost requests seen at dc1-core1:eth3 288 of 288, dc1-core1:eth4 0 of 288, dc1-core2:eth3 0 of 288, dc1-core2:eth4 0 of 288, dc1-dist1:eth2 288 of 288, dc1-dist2:eth2 0 of 288, dc1-service:eth1 0 of 288, dc1-service:eth2 0 of 288, dc1-traffic:eth1 0 of 288, dc1-traffic:eth2 0 of 288, dc2-core1:eth4 0 of 288, dc2-core2:eth4 0 of 288, dc2-dist1:eth2 288 of 288, dc2-dist2:eth2 0 of 288, dc2-service:eth1 0 of 288, dc2-service:eth2 0 of 288, dc2-traffic:eth1 288 of 288, dc2-traffic:eth2 0 of 288; lost replies seen at dc1-core1:eth3 0 of 288, dc1-core1:eth4 0 of 288, dc1-core2:eth3 0 of 288, dc1-core2:eth4 0 of 288, dc1-dist1:eth2 0 of 288, dc1-dist2:eth2 0 of 288, dc1-service:eth1 0 of 288, dc1-service:eth2 0 of 288, dc1-traffic:eth1 0 of 288, dc1-traffic:eth2 0 of 288, dc2-core1:eth4 0 of 288, dc2-core2:eth4 0 of 288, dc2-dist1:eth2 0 of 288, dc2-dist2:eth2 0 of 288, dc2-service:eth1 0 of 288, dc2-service:eth2 0 of 288, dc2-traffic:eth1 0 of 288, dc2-traffic:eth2 0 of 288 |
| 19.857 | dc1-to-dc2-over-dci | 43 pings lost at one ping every 100 ms, traffic stopped for 4.366 to 4.57 s, reply absent at source, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 43, dc1-core1:eth4 0 of 43, dc1-core2:eth3 3 of 43, dc1-core2:eth4 0 of 43, dc1-dist1:eth2 0 of 43, dc1-dist2:eth2 5 of 43, dc1-service:eth1 0 of 43, dc1-service:eth2 0 of 43, dc1-traffic:eth1 38 of 43, dc1-traffic:eth2 5 of 43, dc2-core1:eth4 0 of 43, dc2-core2:eth4 0 of 43, dc2-dist1:eth2 0 of 43, dc2-dist2:eth2 3 of 43, dc2-service:eth1 0 of 43, dc2-service:eth2 0 of 43, dc2-traffic:eth1 0 of 43, dc2-traffic:eth2 3 of 43; lost replies seen at dc1-core1:eth3 3 of 43, dc1-core1:eth4 0 of 43, dc1-core2:eth3 0 of 43, dc1-core2:eth4 0 of 43, dc1-dist1:eth2 3 of 43, dc1-dist2:eth2 0 of 43, dc1-service:eth1 0 of 43, dc1-service:eth2 0 of 43, dc1-traffic:eth1 0 of 43, dc1-traffic:eth2 0 of 43, dc2-core1:eth4 0 of 43, dc2-core2:eth4 0 of 43, dc2-dist1:eth2 3 of 43, dc2-dist2:eth2 0 of 43, dc2-service:eth1 0 of 43, dc2-service:eth2 0 of 43, dc2-traffic:eth1 3 of 43, dc2-traffic:eth2 0 of 43 |
| 20.059 | dc2-to-dc1-over-dci | 41 pings lost at one ping every 100 ms, traffic stopped for 4.163 to 4.368 s, request absent at destination; lost requests seen at dc1-core1:eth3 41 of 41, dc1-core1:eth4 0 of 41, dc1-core2:eth3 0 of 41, dc1-core2:eth4 0 of 41, dc1-dist1:eth2 41 of 41, dc1-dist2:eth2 0 of 41, dc1-service:eth1 0 of 41, dc1-service:eth2 0 of 41, dc1-traffic:eth1 0 of 41, dc1-traffic:eth2 0 of 41, dc2-core1:eth4 0 of 41, dc2-core2:eth4 0 of 41, dc2-dist1:eth2 41 of 41, dc2-dist2:eth2 0 of 41, dc2-service:eth1 0 of 41, dc2-service:eth2 0 of 41, dc2-traffic:eth1 41 of 41, dc2-traffic:eth2 0 of 41 |
| 20.062 | dc1-traffic-via-core1-to-vrrp | 41 pings lost at one ping every 100 ms, traffic stopped for 4.16 to 4.372 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 41, dc1-core1:eth4 0 of 41, dc1-core2:eth3 0 of 41, dc1-core2:eth4 3 of 41, dc1-dist1:eth2 0 of 41, dc1-dist2:eth2 3 of 41, dc1-service:eth1 0 of 41, dc1-service:eth2 0 of 41, dc1-traffic:eth1 38 of 41, dc1-traffic:eth2 3 of 41, dc2-core1:eth4 0 of 41, dc2-core2:eth4 0 of 41, dc2-dist1:eth2 0 of 41, dc2-dist2:eth2 0 of 41, dc2-service:eth1 0 of 41, dc2-service:eth2 0 of 41, dc2-traffic:eth1 0 of 41, dc2-traffic:eth2 0 of 41; lost replies seen at dc1-core1:eth3 0 of 41, dc1-core1:eth4 3 of 41, dc1-core2:eth3 0 of 41, dc1-core2:eth4 0 of 41, dc1-dist1:eth2 3 of 41, dc1-dist2:eth2 0 of 41, dc1-service:eth1 0 of 41, dc1-service:eth2 0 of 41, dc1-traffic:eth1 0 of 41, dc1-traffic:eth2 0 of 41, dc2-core1:eth4 0 of 41, dc2-core2:eth4 0 of 41, dc2-dist1:eth2 0 of 41, dc2-dist2:eth2 0 of 41, dc2-service:eth1 0 of 41, dc2-service:eth2 0 of 41, dc2-traffic:eth1 0 of 41, dc2-traffic:eth2 0 of 41 |
| 20.374 | dc1-traffic-via-dist1-to-dc1-service | 38 pings lost at one ping every 100 ms, traffic stopped for 3.848 to 4.059 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 38, dc1-core1:eth4 0 of 38, dc1-core2:eth3 0 of 38, dc1-core2:eth4 0 of 38, dc1-dist1:eth2 0 of 38, dc1-dist2:eth2 0 of 38, dc1-service:eth1 0 of 38, dc1-service:eth2 0 of 38, dc1-traffic:eth1 38 of 38, dc1-traffic:eth2 0 of 38, dc2-core1:eth4 0 of 38, dc2-core2:eth4 0 of 38, dc2-dist1:eth2 0 of 38, dc2-dist2:eth2 0 of 38, dc2-service:eth1 0 of 38, dc2-service:eth2 0 of 38, dc2-traffic:eth1 0 of 38, dc2-traffic:eth2 0 of 38 |
| 20.987 | recovery | full lab state after reboot of dc1-dist1: fail |
| 22.709 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 24.251 | dc1-dist1 log | interface,info core link down |
| 24.251 | dc1-dist1 log | interface,info core link up |
| 24.259 | dc1-dist1 log | interface,info traffic link down |
| 24.259 | dc1-dist1 log | interface,info traffic link up |
| 24.272 | dc1-dist1 log | interface,info service link down |
| 24.275 | dc1-dist1 log | interface,info service link up |
| 28.336 | recovery | full lab state after reboot of dc1-dist1: pass |
| 44.336 | step | dc1-dist1 reboot recovery |
| 47.336 | step | Reboot dc1-dist2 |
| 47.469 | reboot | dispatching the reboot to dc1-dist2 |
| 47.506 | dc1-dist1 log | bridge,warning "bridge" peer rebooted |
| 47.506 | dc1-dist1 log | bridge,warning "bridge" peer link down |
| 47.511 | dc1-dist2 log | bridge,warning "bridge" peer disconnected |
| 47.511 | dc1-dist2 log | bridge,warning "bridge" peer link down |
| 47.512 | reboot | dc1-dist2 command returned: accepted |
| 47.694 | dc1-traffic-to-dc1-service | 26 pings lost at one ping every 100 ms, traffic stopped for 2.601 to 2.809 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 26, dc1-core1:eth4 0 of 26, dc1-core2:eth3 0 of 26, dc1-core2:eth4 0 of 26, dc1-dist1:eth2 0 of 26, dc1-dist2:eth2 0 of 26, dc1-service:eth1 0 of 26, dc1-service:eth2 0 of 26, dc1-traffic:eth1 0 of 26, dc1-traffic:eth2 26 of 26, dc2-core1:eth4 0 of 26, dc2-core2:eth4 0 of 26, dc2-dist1:eth2 0 of 26, dc2-dist2:eth2 0 of 26, dc2-service:eth1 0 of 26, dc2-service:eth2 0 of 26, dc2-traffic:eth1 0 of 26, dc2-traffic:eth2 0 of 26 |
| 47.711 | dc1-traffic-to-vrrp | 187 pings lost at one ping every 100 ms, traffic stopped for 19.343 to 19.552 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 187, dc1-core1:eth4 161 of 187, dc1-core2:eth3 0 of 187, dc1-core2:eth4 0 of 187, dc1-dist1:eth2 161 of 187, dc1-dist2:eth2 0 of 187, dc1-service:eth1 0 of 187, dc1-service:eth2 0 of 187, dc1-traffic:eth1 161 of 187, dc1-traffic:eth2 26 of 187, dc2-core1:eth4 0 of 187, dc2-core2:eth4 0 of 187, dc2-dist1:eth2 0 of 187, dc2-dist2:eth2 0 of 187, dc2-service:eth1 0 of 187, dc2-service:eth2 0 of 187, dc2-traffic:eth1 0 of 187, dc2-traffic:eth2 0 of 187; lost replies seen at dc1-core1:eth3 0 of 187, dc1-core1:eth4 0 of 187, dc1-core2:eth3 0 of 187, dc1-core2:eth4 161 of 187, dc1-dist1:eth2 0 of 187, dc1-dist2:eth2 131 of 187, dc1-service:eth1 0 of 187, dc1-service:eth2 0 of 187, dc1-traffic:eth1 0 of 187, dc1-traffic:eth2 22 of 187, dc2-core1:eth4 0 of 187, dc2-core2:eth4 0 of 187, dc2-dist1:eth2 0 of 187, dc2-dist2:eth2 0 of 187, dc2-service:eth1 0 of 187, dc2-service:eth2 0 of 187, dc2-traffic:eth1 0 of 187, dc2-traffic:eth2 0 of 187 |
| 65.673 | dc1-dist2 log | interface,info lo link up |
| 65.673 | dc1-dist2 log | interface,info mgmt link up |
| 65.673 | dc1-dist2 log | interface,info service link up |
| 65.673 | dc1-dist2 log | interface,info traffic link up |
| 65.673 | dc1-dist2 log | interface,info core link up |
| 65.673 | dc1-dist2 log | interface,info core link down |
| 65.673 | dc1-dist2 log | interface,info core link up |
| 65.673 | dc1-dist2 log | interface,info traffic link down |
| 65.673 | dc1-dist2 log | interface,info traffic link up |
| 65.673 | dc1-dist2 log | interface,info service link down |
| 65.673 | dc1-dist2 log | interface,info service link up |
| 65.760 | dc1-dist2 log | script,error collector logging could not find the active management route |
| 67.142 | dc1-traffic-to-dc1-service | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination; lost requests seen at dc1-core1:eth3 0 of 1, dc1-core1:eth4 0 of 1, dc1-core2:eth3 0 of 1, dc1-core2:eth4 0 of 1, dc1-dist1:eth2 0 of 1, dc1-dist2:eth2 0 of 1, dc1-service:eth1 0 of 1, dc1-service:eth2 1 of 1, dc1-traffic:eth1 0 of 1, dc1-traffic:eth2 1 of 1, dc2-core1:eth4 0 of 1, dc2-core2:eth4 0 of 1, dc2-dist1:eth2 0 of 1, dc2-dist2:eth2 0 of 1, dc2-service:eth1 0 of 1, dc2-service:eth2 0 of 1, dc2-traffic:eth1 0 of 1, dc2-traffic:eth2 0 of 1 |
| 68.193 | recovery | full lab state after reboot of dc1-dist2: fail |
| 75.539 | recovery | full lab state after reboot of dc1-dist2: pass |
| 91.539 | step | dc1-dist2 reboot recovery |
| 94.540 | steps | last step ended |
| 95.450 | state | check after the steps: pass |
| 95.450 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 95.450 | state | Every switch runs with spanning tree off. pass |
| 95.450 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 95.450 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 95.450 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 95.450 | state | Both cables of every host are eligible in its LACP bond. pass |
| 95.450 | streams | measurement ended; captures wait for final replies |
| 95.980 | stopped | captures and streams stopped |
| 96.010 | dc1-core1 log | script,info networka distribution-reboot end |
| 96.041 | dc1-core2 log | script,info networka distribution-reboot end |
| 96.087 | dc1-dist1 log | script,info networka distribution-reboot end |
| 96.112 | dc1-dist2 log | script,info networka distribution-reboot end |
| 96.149 | dc1-firewall log | script,info networka distribution-reboot end |
| 96.189 | dc2-core1 log | script,info networka distribution-reboot end |
| 96.222 | dc2-core2 log | script,info networka distribution-reboot end |
| 96.259 | dc2-dist1 log | script,info networka distribution-reboot end |
| 96.297 | dc2-dist2 log | script,info networka distribution-reboot end |
| 96.336 | dc2-firewall log | script,info networka distribution-reboot end |
| 96.341 | switch log | marker 'networka distribution-reboot end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
