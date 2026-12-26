# PASS — firewall-loss

Power off the dc1 firewall, withdraw its data links, and bring it back with a fresh boot. The dc2 firewall must take over the VRRP address, and dc1 must take it back after power returns. The streams between hosts cross no firewall and must continue; the pings to the VRRP address may stop only while the address moves.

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
| dc1-firewall power lost | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 27 at one ping every 100 ms | 2.70787 to 2.91267 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 28 at one ping every 100 ms | 2.80517 to 3.01006 s | pass |
| dc1-firewall power lost | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc1-traffic:via-core1 → 198.18.40.1 | 4 s | 27 at one ping every 100 ms | 2.70743 to 2.91171 s | pass |
| dc1-firewall power lost | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power lost | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc1-traffic:via-core1 → 198.18.40.1 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| dc1-firewall power restored | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:via-dist1 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:via-dist1 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc1-traffic:via-core1 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:vlan390 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Power recovery | dc2-traffic:via-core1 → 198.18.40.3 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**dc1-firewall power lost state** · pass
- The dc2 firewall owns the VRRP address. · pass

**Power loss of dc1-firewall** · pass

- Data cables lost carrier and the guest was paused for 20.145 s.
- The new boot was detected at +24.314 s, with all lab checks passing at +35.974 s after power-on dispatch, against a 180 s recovery deadline.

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
- dc1-core1:eth1 · 410 frames (205 from 52:54:00:0a:cf:01, 205 from 52:54:00:2c:52:01), most in 10 s: 58, from 55.5187 s (dc1-firewall power restored), most in 1 s: 12 · pass.
- dc1-core2:eth1 · 410 frames (205 from 52:54:00:0a:cf:01, 205 from 52:54:00:2c:52:01), most in 10 s: 58, from 55.5187 s (dc1-firewall power restored), most in 1 s: 12 · pass.

## Frame-rate check · dc1-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc1-dist1:eth1 · 386 frames (193 from 52:54:00:38:9d:01, 193 from 52:54:00:fb:ff:01), most in 10 s: 50, from 29.7388 s (dc1-firewall power lost), most in 1 s: 10 · pass.
- dc1-dist2:eth1 · 386 frames (193 from 52:54:00:38:9d:01, 193 from 52:54:00:fb:ff:01), most in 10 s: 50, from 29.7388 s (dc1-firewall power lost), most in 1 s: 10 · pass.

## Frame-rate check · dc2-core-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-core1:eth1 · 406 frames (203 from 52:54:00:f9:51:01, 203 from 52:54:00:fd:7e:01), most in 10 s: 58, from 53.8174 s (dc1-firewall power restored), most in 1 s: 16 · pass.
- dc2-core2:eth1 · 406 frames (203 from 52:54:00:f9:51:01, 203 from 52:54:00:fd:7e:01), most in 10 s: 58, from 53.8174 s (dc1-firewall power restored), most in 1 s: 16 · pass.

## Frame-rate check · dc2-dist-peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- dc2-dist1:eth1 · 404 frames (202 from 52:54:00:68:b2:01, 202 from 52:54:00:6e:dc:01), most in 10 s: 56, from 13.6453 s (dc1-firewall power lost), most in 1 s: 12 · pass.
- dc2-dist2:eth1 · 404 frames (202 from 52:54:00:68:b2:01, 202 from 52:54:00:6e:dc:01), most in 10 s: 56, from 13.6453 s (dc1-firewall power lost), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | dc1-core1 -0.798512 to 86.5301 s, dc1-core2 -0.767181 to 86.5658 s, dc1-dist1 -0.726566 to 86.6148 s, dc1-dist2 -0.699152 to 86.6507 s, dc1-firewall -0.670505 to 86.6951 s, dc2-core1 -0.629812 to 86.7424 s, dc2-core2 -0.591225 to 86.7783 s, dc2-dist1 -0.558848 to 86.8112 s, dc2-dist2 -0.532647 to 86.8369 s, dc2-firewall -0.489623 to 86.875 s | must\_not heartbeat timeout | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.717 | test | firewall-loss started in lab large-mlag |
| -0.825 | state | lab state before the test, try 1: pass |
| -0.799 | dc1-core1 log | script,info networka firewall-loss start |
| -0.767 | dc1-core2 log | script,info networka firewall-loss start |
| -0.727 | dc1-dist1 log | script,info networka firewall-loss start |
| -0.699 | dc1-dist2 log | script,info networka firewall-loss start |
| -0.671 | dc1-firewall log | script,info networka firewall-loss start |
| -0.630 | dc2-core1 log | script,info networka firewall-loss start |
| -0.591 | dc2-core2 log | script,info networka firewall-loss start |
| -0.559 | dc2-dist1 log | script,info networka firewall-loss start |
| -0.533 | dc2-dist2 log | script,info networka firewall-loss start |
| -0.490 | dc2-firewall log | script,info networka firewall-loss start |
| -0.487 | switch log | marker 'networka firewall-loss start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.211 | state | check before the steps: pass |
| -0.211 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.211 | state | Every switch runs with spanning tree off. pass |
| -0.211 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.211 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.211 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.211 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.144 | capture | started at dc1-core1:eth1 |
| -0.144 | capture | started at dc1-core1:eth3 |
| -0.144 | capture | started at dc1-core1:eth4 |
| -0.143 | capture | started at dc1-core2:eth1 |
| -0.143 | capture | started at dc1-core2:eth3 |
| -0.143 | capture | started at dc1-core2:eth4 |
| -0.143 | capture | started at dc1-dist1:eth1 |
| -0.142 | capture | started at dc1-dist1:eth2 |
| -0.141 | capture | started at dc1-dist2:eth1 |
| -0.140 | capture | started at dc1-dist2:eth2 |
| -0.139 | capture | started at dc1-service:bond0 |
| -0.139 | capture | started at dc1-service:eth1 |
| -0.139 | capture | started at dc1-service:eth2 |
| -0.139 | capture | started at dc1-traffic:bond0 |
| -0.139 | capture | started at dc1-traffic:eth1 |
| -0.139 | capture | started at dc1-traffic:eth2 |
| -0.138 | capture | started at dc1-traffic:via-core1 |
| -0.138 | capture | started at dc1-traffic:via-dist1 |
| -0.138 | capture | started at dc1-traffic:vlan390 |
| -0.138 | capture | started at dc2-core1:eth1 |
| -0.137 | capture | started at dc2-core1:eth4 |
| -0.137 | capture | started at dc2-core2:eth1 |
| -0.136 | capture | started at dc2-core2:eth4 |
| -0.136 | capture | started at dc2-dist1:eth1 |
| -0.136 | capture | started at dc2-dist1:eth2 |
| -0.136 | capture | started at dc2-dist2:eth1 |
| -0.136 | capture | started at dc2-dist2:eth2 |
| -0.136 | capture | started at dc2-service:bond0 |
| -0.136 | capture | started at dc2-service:eth1 |
| -0.135 | capture | started at dc2-service:eth2 |
| -0.135 | capture | started at dc2-traffic:bond0 |
| -0.135 | capture | started at dc2-traffic:eth1 |
| -0.135 | capture | started at dc2-traffic:via-core1 |
| -0.135 | capture | started at dc2-traffic:vlan390 |
| -0.084 | capture | started at dc2-traffic:eth2 |
| -0.084 | capture | started at dc2-traffic:via-dist1 |
| -0.030 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.026 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.022 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.017 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.016 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.015 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| -0.010 | dc1-traffic-via-dist1-to-dc1-service | started from dc1-traffic:via-dist1 to dc1-service:bond0 at 10.110.0.17 |
| -0.006 | dc2-traffic-via-dist1-to-dc2-service | started from dc2-traffic:via-dist1 to dc2-service:bond0 at 10.120.0.27 |
| -0.005 | dc1-traffic-via-core1-to-vrrp | started from dc1-traffic:via-core1 to 198.18.40.1 |
| -0.004 | dc2-traffic-to-dc2-firewall | started from dc2-traffic:vlan390 to 198.18.40.3 |
| -0.003 | dc2-traffic-via-core1-to-dc2-firewall | started from dc2-traffic:via-core1 to 198.18.40.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 5.058 | quiet window | clean |
| 5.058 | step | Baseline |
| 9.058 | step | dc1-firewall power lost |
| 9.417 | power | cutting power to dc1-firewall |
| 9.424 | dc1-core2 log | interface,info firewall link down |
| 9.441 | dc2-traffic-to-vrrp | 28 pings lost at one ping every 100 ms, traffic stopped for 2.805 to 3.01 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 28, dc1-core1:eth4 0 of 28, dc1-core2:eth3 28 of 28, dc1-core2:eth4 0 of 28, dc1-dist1:eth2 0 of 28, dc1-dist2:eth2 27 of 28, dc1-service:eth1 0 of 28, dc1-service:eth2 0 of 28, dc1-traffic:eth1 0 of 28, dc1-traffic:eth2 0 of 28, dc2-core1:eth4 0 of 28, dc2-core2:eth4 0 of 28, dc2-dist1:eth2 0 of 28, dc2-dist2:eth2 28 of 28, dc2-service:eth1 0 of 28, dc2-service:eth2 0 of 28, dc2-traffic:eth1 0 of 28, dc2-traffic:eth2 28 of 28; lost replies seen at dc1-core1:eth3 0 of 28, dc1-core1:eth4 0 of 28, dc1-core2:eth3 0 of 28, dc1-core2:eth4 0 of 28, dc1-dist1:eth2 0 of 28, dc1-dist2:eth2 0 of 28, dc1-service:eth1 0 of 28, dc1-service:eth2 0 of 28, dc1-traffic:eth1 0 of 28, dc1-traffic:eth2 0 of 28, dc2-core1:eth4 0 of 28, dc2-core2:eth4 0 of 28, dc2-dist1:eth2 0 of 28, dc2-dist2:eth2 0 of 28, dc2-service:eth1 0 of 28, dc2-service:eth2 0 of 28, dc2-traffic:eth1 0 of 28, dc2-traffic:eth2 0 of 28 |
| 9.451 | dc1-traffic-to-vrrp | 27 pings lost at one ping every 100 ms, traffic stopped for 2.708 to 2.913 s, reply absent at source; lost requests seen at dc1-core1:eth3 0 of 27, dc1-core1:eth4 0 of 27, dc1-core2:eth3 26 of 27, dc1-core2:eth4 0 of 27, dc1-dist1:eth2 0 of 27, dc1-dist2:eth2 27 of 27, dc1-service:eth1 0 of 27, dc1-service:eth2 0 of 27, dc1-traffic:eth1 0 of 27, dc1-traffic:eth2 27 of 27, dc2-core1:eth4 0 of 27, dc2-core2:eth4 0 of 27, dc2-dist1:eth2 0 of 27, dc2-dist2:eth2 0 of 27, dc2-service:eth1 0 of 27, dc2-service:eth2 0 of 27, dc2-traffic:eth1 0 of 27, dc2-traffic:eth2 0 of 27; lost replies seen at dc1-core1:eth3 0 of 27, dc1-core1:eth4 0 of 27, dc1-core2:eth3 0 of 27, dc1-core2:eth4 0 of 27, dc1-dist1:eth2 0 of 27, dc1-dist2:eth2 0 of 27, dc1-service:eth1 0 of 27, dc1-service:eth2 0 of 27, dc1-traffic:eth1 0 of 27, dc1-traffic:eth2 0 of 27, dc2-core1:eth4 0 of 27, dc2-core2:eth4 0 of 27, dc2-dist1:eth2 0 of 27, dc2-dist2:eth2 0 of 27, dc2-service:eth1 0 of 27, dc2-service:eth2 0 of 27, dc2-traffic:eth1 0 of 27, dc2-traffic:eth2 0 of 27 |
| 9.461 | dc1-core1 log | interface,info firewall link down |
| 9.498 | dc1-traffic-via-core1-to-vrrp | 27 pings lost at one ping every 100 ms, traffic stopped for 2.707 to 2.912 s, reply absent at source; lost requests seen at dc1-core1:eth3 27 of 27, dc1-core1:eth4 0 of 27, dc1-core2:eth3 0 of 27, dc1-core2:eth4 0 of 27, dc1-dist1:eth2 27 of 27, dc1-dist2:eth2 0 of 27, dc1-service:eth1 0 of 27, dc1-service:eth2 0 of 27, dc1-traffic:eth1 27 of 27, dc1-traffic:eth2 0 of 27, dc2-core1:eth4 0 of 27, dc2-core2:eth4 0 of 27, dc2-dist1:eth2 0 of 27, dc2-dist2:eth2 0 of 27, dc2-service:eth1 0 of 27, dc2-service:eth2 0 of 27, dc2-traffic:eth1 0 of 27, dc2-traffic:eth2 0 of 27; lost replies seen at dc1-core1:eth3 0 of 27, dc1-core1:eth4 0 of 27, dc1-core2:eth3 0 of 27, dc1-core2:eth4 0 of 27, dc1-dist1:eth2 0 of 27, dc1-dist2:eth2 0 of 27, dc1-service:eth1 0 of 27, dc1-service:eth2 0 of 27, dc1-traffic:eth1 0 of 27, dc1-traffic:eth2 0 of 27, dc2-core1:eth4 0 of 27, dc2-core2:eth4 0 of 27, dc2-dist1:eth2 0 of 27, dc2-dist2:eth2 0 of 27, dc2-service:eth1 0 of 27, dc2-service:eth2 0 of 27, dc2-traffic:eth1 0 of 27, dc2-traffic:eth2 0 of 27 |
| 9.629 | dc1-core2 log | interface,info ether5 link down |
| 9.895 | dc1-core1 log | interface,info ether5 link down |
| 9.948 | power | dc1-firewall off and all data cables down |
| 12.257 | dc2-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 29.994 | state | dc1-firewall power lost pass |
| 29.994 | step | dc1-firewall power restored |
| 30.093 | power | restoring power to dc1-firewall |
| 30.361 | dc1-core1 log | interface,info firewall link up |
| 30.434 | dc1-core2 log | interface,info firewall link up |
| 30.642 | dc1-core2 log | interface,info ether5 link up (speed 10G, full duplex) |
| 30.909 | dc1-core1 log | interface,info ether5 link up (speed 10G, full duplex) |
| 31.071 | power | dc1-firewall running and all data cables up |
| 54.133 | dc1-firewall log | system,error,critical login failure for user admin from fe80::5054:1ff:fe5f:9f00 via rest-api |
| 58.707 | recovery | full lab state after the power loss of dc1-firewall: fail |
| 58.857 | dc1-firewall log | vrrp,info vrrp390 now MASTER, master down timer |
| 58.861 | dc2-firewall log | vrrp,info vrrp390 now BACKUP, got higher priority 150 from 198.18.40.2 |
| 66.068 | recovery | full lab state after the power loss of dc1-firewall: pass |
| 82.068 | step | Power recovery |
| 85.068 | steps | last step ended |
| 85.970 | state | check after the steps: pass |
| 85.970 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 85.970 | state | Every switch runs with spanning tree off. pass |
| 85.970 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 85.970 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 85.970 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 85.970 | state | Both cables of every host are eligible in its LACP bond. pass |
| 85.970 | streams | measurement ended; captures wait for final replies |
| 86.497 | stopped | captures and streams stopped |
| 86.530 | dc1-core1 log | script,info networka firewall-loss end |
| 86.566 | dc1-core2 log | script,info networka firewall-loss end |
| 86.615 | dc1-dist1 log | script,info networka firewall-loss end |
| 86.651 | dc1-dist2 log | script,info networka firewall-loss end |
| 86.695 | dc1-firewall log | script,info networka firewall-loss end |
| 86.742 | dc2-core1 log | script,info networka firewall-loss end |
| 86.778 | dc2-core2 log | script,info networka firewall-loss end |
| 86.811 | dc2-dist1 log | script,info networka firewall-loss end |
| 86.837 | dc2-dist2 log | script,info networka firewall-loss end |
| 86.875 | dc2-firewall log | script,info networka firewall-loss end |
| 86.877 | switch log | marker 'networka firewall-loss end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
